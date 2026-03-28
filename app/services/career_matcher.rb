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

    scores.each do |career, _score|
      @user.suggested_careers.create!(career: career)
    end
  end

  private

  def score_career(career)
    attrs = career.career_attributes
    score = 0

    score += score_environment(attrs)
    score += score_travel(attrs)
    score += score_team(attrs)
    score += score_salary(attrs)
    score += score_values(attrs)
    score += score_barriers(attrs)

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
    work_style = attrs["work_style"]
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
  def score_salary(attrs)
    answer = answer_value(4)
    return 0 unless answer

    min_salary = SALARY_MAP[answer] || parse_numeric_salary(answer)
    return 0 unless min_salary

    earning = attrs["earning_potential"].to_i
    if earning >= min_salary
      10
    elsif earning >= min_salary * 0.85
      # Close but not quite — small penalty instead of harsh one
      -5
    else
      -20
    end
  end

  # Q5: "What do you want most in a new career?" (position 5, multiselect)
  def score_values(attrs)
    answer = answer_value(5)
    return 0 unless answer

    values = Array(answer)
    score = 0

    values.each do |value|
      score += case value
      when "Stability"
        attrs["job_growth"] == "high" ? 5 : (attrs["job_growth"] == "medium" ? 3 : 0)
      when "Good Pay"
        [attrs["earning_potential"].to_i / 20000, 5].min
      when "Opportunity"
        s = 0
        s += 3 if attrs["job_growth"] == "high"
        s += 2 if attrs["trending"]
        s
      when "Challenge"
        %w[hands_on analytical].include?(attrs["work_style"]) ? 4 : 0
      when "Overtime"
        attrs["work_style"] == "hands_on" ? 4 : 0
      when "Set Schedule", "Day Shift"
        %w[office remote].include?(attrs["environment"]) ? 4 : 0
      when "Comfort"
        %w[office remote].include?(attrs["environment"]) ? 4 : 0
      when "Travel"
        %w[outdoors mixed].include?(attrs["environment"]) ? 4 : 0
      when "Union"
        attrs["apprenticeship_available"] ? 5 : 0
      when "Help People", "Doing Good"
        attrs["work_style"] == "social" ? 5 : 1
      else
        0
      end
    end

    score
  end

  # Q6: "What has stopped you from getting a career in Skilled Trades?" (position 6, multiselect)
  def score_barriers(attrs)
    answer = answer_value(6)
    return 0 unless answer

    barriers = Array(answer)
    score = 0

    barriers.each do |barrier|
      score += case barrier
      when "Transportation"
        if attrs["environment"] == "remote"
          5
        elsif %w[outdoors mixed].include?(attrs["environment"])
          -5
        else
          0
        end
      when "Education"
        LOW_EDUCATION.include?(attrs["education_level"]) ? 4 : -6
      when "Finances", "Time"
        attrs["commitment_level"] == "low" ? 4 : (attrs["commitment_level"] == "high" ? -5 : 0)
      when "Health"
        if %w[office remote].include?(attrs["environment"])
          4
        elsif attrs["work_style"] == "hands_on"
          -5
        else
          0
        end
      when "Personal Safety Concerns"
        if %w[office remote].include?(attrs["environment"])
          4
        elsif %w[outdoors workshop].include?(attrs["environment"])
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

  def answer_value(position)
    @answers[position]&.answer&.dig("value")
  end

  def parse_numeric_salary(value)
    # Handle range slider values (numeric strings)
    num = value.to_i
    num > 0 ? num : nil
  end
end
