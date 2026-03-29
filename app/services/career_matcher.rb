class CareerMatcher
  # Q4 salary choices → minimum salary floor
  SALARY_MAP = {
    "$19/hr $40,000/year" => 40000,
    "$24/hr $50,000/year" => 50000,
    "$29/hr $60,000/year" => 60000,
    "$34/hr $70,000/year" => 70000,
    "$38/hr $80,000/year" => 80000
  }.freeze

  # Q1 indoor/outdoor preference → which career environments are favorable
  ENVIRONMENT_PREFERENCE = {
    "Always Indoors"    => { favor: %w[office remote workshop], penalize: %w[outdoors] },
    "Mostly Indoors"    => { favor: %w[office remote workshop], penalize: %w[outdoors] },
    "Indoors & Outdoors" => { favor: %w[mixed], penalize: [] },
    "Mostly Outdoors"   => { favor: %w[outdoors mixed], penalize: %w[office remote] },
    "Always Outdoors"   => { favor: %w[outdoors mixed], penalize: %w[office remote workshop] }
  }.freeze

  # Q3 collaboration preference → which team sizes are favorable
  TEAM_PREFERENCE = {
    "All by myself"       => { favor: %w[alone independent], penalize: %w[large] },
    "Mostly alone"        => { favor: %w[alone independent small], penalize: %w[large] },
    "Both"                => { favor: %w[small], penalize: [] },
    "Mostly with others"  => { favor: %w[small large], penalize: %w[alone] },
    "Always in a group"   => { favor: %w[large small], penalize: %w[alone independent] }
  }.freeze

  # Q2 travel willingness → mobility level (1-5)
  TRAVEL_LEVEL = {
    "My Neighborhood"  => 1,
    "My Community"     => 2,
    "Anywhere in RVA"  => 3,
    "Across Virginia"  => 4,
    "Across the U.S."  => 5
  }.freeze

  # Education levels from least to most schooling
  LOW_EDUCATION = %w[none hs_diploma certificate postsecondary_nondegree].freeze

  def initialize(user)
    @user = user
    @answers = user.user_answers.includes(:question).index_by { |ua| ua.question.position }
  end

  def match!
    scores = Career.active.map { |career| [career, score_career(career)] }
    scores.sort_by! { |_, score| -score }

    @user.suggested_careers.destroy_all

    scores.each do |career, score|
      @user.suggested_careers.create!(career: career, score: score)
    end
  end

  private

  def score_career(career)
    attrs = career.career_attributes
    score = 0.0

    score += score_environment(attrs)
    score += score_travel(attrs)
    score += score_team(attrs)
    score += score_salary(attrs)
    score += score_values(attrs)
    score += score_barriers(attrs)
    score += score_rva_fit(attrs)

    # Bonus for trending careers
    score += 3 if attrs["trending"]

    score
  end

  # Q1: "Where do you like to work?" (position 1)
  def score_environment(attrs)
    answer = answer_value(1)
    return 0 unless answer

    pref = ENVIRONMENT_PREFERENCE[answer]
    return 0 unless pref

    env = attrs["environment"]
    if pref[:favor].include?(env)
      8
    elsif pref[:penalize].include?(env)
      -5
    else
      0
    end
  end

  # Q2: "Where are you willing and able to travel?" (position 2)
  def score_travel(attrs)
    answer = answer_value(2)
    return 0 unless answer

    level = TRAVEL_LEVEL[answer] || 3
    env = attrs["environment"]
    team_size = attrs["team_size"]

    score = 0

    if level <= 2
      # Limited mobility → favor stationary/remote jobs
      score += 6 if env == "remote"
      score += 3 if env == "office"
      score -= 4 if %w[outdoors mixed].include?(env)
    elsif level >= 4
      # Wide travel willingness → bonus for mobile/independent jobs
      score += 4 if %w[outdoors mixed].include?(env)
      score += 4 if %w[alone independent].include?(team_size)
    end

    score
  end

  # Q3: "How do you like to work?" (position 3)
  def score_team(attrs)
    answer = answer_value(3)
    return 0 unless answer

    pref = TEAM_PREFERENCE[answer]
    return 0 unless pref

    team = attrs["team_size"]
    if pref[:favor].include?(team)
      6
    elsif pref[:penalize].include?(team)
      -4
    else
      0
    end
  end

  # Q4: "How much money would make your life comfortable?" (position 4)
  # Now uses proportional scoring instead of binary thresholds
  def score_salary(attrs)
    answer = answer_value(4)
    return 0 unless answer

    min_salary = SALARY_MAP[answer] || parse_numeric_salary(answer)
    return 0 unless min_salary

    earning = attrs["earning_potential"].to_i

    if earning >= min_salary
      # Proportional bonus: careers that exceed the target by more score higher
      # Base 6 points for meeting target, up to +6 more for exceeding it
      overshoot = (earning - min_salary).to_f / min_salary
      6 + [overshoot * 12, 6].min
    elsif earning >= min_salary * 0.85
      # Close but not quite — mild penalty scaled by how close
      closeness = (earning - min_salary * 0.85).to_f / (min_salary * 0.15)
      -2 - (3 * (1 - closeness))
    else
      # Well below target — steep penalty scaled by gap
      gap = (min_salary - earning).to_f / min_salary
      -8 - [gap * 15, 12].min
    end
  end

  # Q5: "What do you want most in a new career?" (position 5, multiselect)
  # Uses more career attributes for finer-grained differentiation
  def score_values(attrs)
    answer = answer_value(5)
    return 0 unless answer

    values = Array(answer)
    score = 0.0

    values.each do |value|
      score += case value
      when "Stability"
        # Use growth rate for granularity instead of just high/medium/low
        growth = attrs["growth_rate_percent"].to_f
        base = attrs["job_growth"] == "high" ? 4 : (attrs["job_growth"] == "medium" ? 2 : 0)
        # Bonus for high local employment (more stable market)
        local_boost = attrs["rva_employment"].to_i > 2000 ? 2 : (attrs["rva_employment"].to_i > 1000 ? 1 : 0)
        base + local_boost
      when "Good Pay"
        # More granular: scale from 0-7 based on earning potential
        earning = attrs["earning_potential"].to_i
        [earning.to_f / 20000, 7].min
      when "Opportunity"
        # Use actual growth rate percentage for finer differentiation
        growth = attrs["growth_rate_percent"].to_f
        openings = attrs["annual_openings"].to_i
        s = 0.0
        s += [growth / 10.0, 3].min  # up to 3 points for growth rate
        s += 2 if attrs["trending"]
        s += [openings / 30.0, 2].min  # up to 2 points for local openings volume
        s
      when "Challenge"
        s = 0.0
        s += 3 if %w[hands_on analytical].include?(attrs["work_style"])
        s += 2 if attrs["commitment_level"] == "high"
        s += 1 if attrs["requires_additional_school"]
        s
      when "Overtime"
        s = 0.0
        s += 3 if attrs["work_style"] == "hands_on"
        s += 2 if %w[outdoors mixed workshop].include?(attrs["environment"])
        s
      when "Set Schedule", "Day Shift"
        s = 0.0
        s += 3 if %w[office remote].include?(attrs["environment"])
        s += 2 if %w[large small].include?(attrs["team_size"])
        s -= 2 if attrs["work_style"] == "independent"
        s
      when "Comfort"
        s = 0.0
        s += 3 if %w[office remote].include?(attrs["environment"])
        s += 2 if attrs["environment"] == "remote"  # extra for remote
        s -= 2 if attrs["environment"] == "outdoors"
        s
      when "Travel"
        s = 0.0
        s += 3 if %w[outdoors mixed].include?(attrs["environment"])
        s += 2 if %w[alone independent].include?(attrs["team_size"])
        s
      when "Union"
        attrs["apprenticeship_available"] ? 5 : 0
      when "Help People"
        s = 0.0
        s += 4 if attrs["work_style"] == "social"
        s += 2 if attrs["demand_outlook"] == "strong_now"
        s
      when "Doing Good"
        s = 0.0
        s += 4 if attrs["work_style"] == "social"
        s += 2 if attrs["trending"]
        s
      else
        0
      end
    end

    score
  end

  # Q6: "What has stopped you from getting a career in Skilled Trades?" (position 6, multiselect)
  # More granular barrier scoring using education_level and commitment_level
  def score_barriers(attrs)
    answer = answer_value(6)
    return 0 unless answer

    barriers = Array(answer)
    score = 0.0

    barriers.each do |barrier|
      score += case barrier
      when "Transportation"
        if attrs["environment"] == "remote"
          5
        elsif attrs["environment"] == "office"
          1
        elsif %w[outdoors mixed].include?(attrs["environment"])
          -5
        else
          0
        end
      when "Education"
        # Granular: scale by education level
        case attrs["education_level"]
        when "none", "hs_diploma"
          5
        when "certificate", "postsecondary_nondegree"
          2
        when "apprenticeship"
          0
        when "associate"
          -3
        when "bachelor"
          -6
        else
          0
        end
      when "Time & Money"
        case attrs["commitment_level"]
        when "low"
          5
        when "medium"
          -1
        when "high"
          -5
        else
          0
        end
      when "Health"
        if attrs["environment"] == "remote"
          5
        elsif attrs["environment"] == "office"
          3
        elsif attrs["work_style"] == "hands_on"
          -5
        else
          0
        end
      when "Safety Concerns"
        if %w[office remote].include?(attrs["environment"])
          4
        elsif attrs["environment"] == "outdoors"
          -5
        elsif attrs["environment"] == "workshop"
          -3
        else
          0
        end
      when "Background"
        # Careers with lower barriers to entry and less licensing
        case attrs["education_level"]
        when "none", "hs_diploma"
          3
        when "certificate"
          1
        else
          -2
        end
      when "Language"
        # Favor hands-on/independent work with less verbal demand
        s = 0.0
        s += 3 if %w[hands_on independent].include?(attrs["work_style"])
        s += 2 if %w[alone independent].include?(attrs["team_size"])
        s -= 3 if attrs["work_style"] == "social"
        s
      when "Accessibility"
        if attrs["environment"] == "remote"
          5
        elsif attrs["environment"] == "office"
          2
        elsif attrs["environment"] == "outdoors"
          -4
        else
          0
        end
      else
        0
      end
    end

    score
  end

  # Use RVA-specific labor market data to differentiate careers
  # that would otherwise score identically on preference dimensions
  def score_rva_fit(attrs)
    score = 0.0

    # Local demand: careers with more annual openings are more actionable
    openings = attrs["annual_openings"].to_i
    score += [openings / 25.0, 3].min

    # Location quotient: RVA has above-average concentration = better local market
    lq = attrs["rva_location_quotient"].to_f
    if lq >= 1.5
      score += 2
    elsif lq >= 1.0
      score += 1
    end

    # Growth rate gives tiebreaking differentiation between similar careers
    growth = attrs["growth_rate_percent"].to_f
    score += [growth / 10.0, 2].min

    score
  end

  def answer_value(position)
    @answers[position]&.answer&.dig("value")
  end

  def parse_numeric_salary(value)
    # Handle range slider values (numeric strings)
    num = value.to_i
    num > 0 ? num : nil
  end
end
