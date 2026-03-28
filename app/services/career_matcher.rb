class CareerMatcher
  SALARY_MAP = {
    "$30,000 - $40,000" => 30000,
    "$40,000 - $55,000" => 40000,
    "$55,000 - $75,000" => 55000,
    "$75,000+" => 75000
  }.freeze

  TRAINING_MAP = {
    "None - I want to start now" => 0,
    "Up to 6 months" => 6,
    "6 months to 1 year" => 12,
    "1 to 2 years" => 24,
    "2+ years" => 999
  }.freeze

  COMMITMENT_MONTHS = {
    "low" => 6,
    "medium" => 18,
    "high" => 36
  }.freeze

  ENVIRONMENT_MAP = {
    "Office" => %w[office],
    "Outdoors" => %w[outdoors mixed],
    "Workshop / Lab" => %w[workshop],
    "Remote / Home" => %w[remote],
    "Mixed" => %w[mixed office outdoors workshop remote]
  }.freeze

  TEAM_MAP = {
    "Alone" => %w[alone independent],
    "Small team (2-5)" => %w[small],
    "Large team" => %w[large],
    "Mix of both" => %w[small large alone independent]
  }.freeze

  VALUES_MAP = {
    "Job stability" => ->(attrs) { attrs["job_growth"] == "high" ? 10 : (attrs["job_growth"] == "medium" ? 5 : 0) },
    "High earning potential" => ->(attrs) { [attrs["earning_potential"].to_i / 10000, 10].min },
    "Helping others" => ->(attrs) { %w[social].include?(attrs["work_style"]) ? 10 : 3 },
    "Creative expression" => ->(attrs) { %w[creative].include?(attrs["work_style"]) ? 10 : 2 },
    "Work-life balance" => ->(attrs) { attrs["environment"] == "remote" ? 10 : 5 }
  }.freeze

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

    # Q1: Hands-on preference (position 1)
    if (answer = answer_value(1))
      if answer == "yes"
        score += 10 if %w[hands_on].include?(attrs["work_style"])
      else
        score -= 5 if %w[hands_on].include?(attrs["work_style"])
        score += 5 if %w[analytical creative social independent].include?(attrs["work_style"])
      end
    end

    # Q2: Work environment (position 2)
    if (answer = answer_value(2))
      matching_envs = ENVIRONMENT_MAP[answer] || []
      score += 8 if matching_envs.include?(attrs["environment"])
    end

    # Q3: Tech comfort (position 3)
    if (answer = answer_value(3))
      tech_comfort = answer.to_i
      if tech_comfort >= 4
        score += 8 if %w[analytical].include?(attrs["work_style"])
      elsif tech_comfort <= 2
        score += 5 if %w[hands_on social independent].include?(attrs["work_style"])
        score -= 3 if %w[analytical].include?(attrs["work_style"])
      end
    end

    # Q4: Team preference (position 4)
    if (answer = answer_value(4))
      matching_teams = TEAM_MAP[answer] || []
      score += 6 if matching_teams.include?(attrs["team_size"])
    end

    # Q5: Salary requirement (position 5)
    if (answer = answer_value(5))
      min_salary = SALARY_MAP[answer] || 0
      earning = attrs["earning_potential"].to_i
      if earning >= min_salary
        score += 10
      else
        score -= 20
      end
    end

    # Q6: Training willingness (position 6)
    if (answer = answer_value(6))
      max_months = TRAINING_MAP[answer] || 999
      career_months = COMMITMENT_MONTHS[attrs["commitment_level"]] || 18
      if career_months <= max_months
        score += 8
      else
        score -= 15
      end
    end

    # Q7: Transportation (position 7)
    if (answer = answer_value(7))
      if answer == "no"
        score += 8 if attrs["environment"] == "remote"
        score -= 5 if %w[outdoors mixed].include?(attrs["environment"])
      end
    end

    # Q8: Career values (position 8)
    if (answer = answer_value(8))
      scorer = VALUES_MAP[answer]
      score += scorer.call(attrs) if scorer
    end

    # Q10: Advancement importance (position 10)
    if (answer = answer_value(10))
      importance = answer.to_i
      if importance >= 4
        score += 8 if attrs["job_growth"] == "high"
        score += 4 if attrs["job_growth"] == "medium"
      end
    end

    # Bonus for trending careers
    score += 3 if attrs["trending"]

    score
  end

  def answer_value(position)
    @answers[position]&.answer&.dig("value")
  end
end
