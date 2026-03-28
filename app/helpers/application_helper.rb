module ApplicationHelper
  def goal_alignment(user_answer, career_attrs)
    question = user_answer.question
    value = user_answer.answer["value"]
    return nil if value.blank?
    value = value.join(", ") if value.is_a?(Array)

    case question.position
    when 1 # Hands-on work
      hands_on = career_attrs["work_style"] == "hands_on"
      if value == "yes"
        { you_said: "You enjoy working with your hands",
          career_offers: hands_on ? "This is a hands-on career" : "This career is more #{career_attrs['work_style']&.humanize&.downcase}",
          match: hands_on ? :strong : :weak }
      else
        { you_said: "You prefer non-hands-on work",
          career_offers: hands_on ? "This is a hands-on career" : "This career is #{career_attrs['work_style']&.humanize&.downcase}-oriented",
          match: hands_on ? :weak : :strong }
      end
    when 2 # Work environment
      env = career_attrs["environment"]
      env_match = case value
      when "Office" then env == "office"
      when "Outdoors" then %w[outdoors mixed].include?(env)
      when "Workshop / Lab" then env == "workshop"
      when "Remote / Home" then env == "remote"
      when "Mixed" then true
      end
      { you_said: "You prefer a #{value.downcase} environment",
        career_offers: "This career is typically #{env}",
        match: env_match ? :strong : :partial }
    when 3 # Tech comfort
      tech_career = %w[analytical].include?(career_attrs["work_style"])
      comfort = value.to_i
      if comfort >= 4
        { you_said: "You're comfortable with technology",
          career_offers: tech_career ? "Technology is central to this career" : "Some technology involved",
          match: tech_career ? :strong : :partial }
      elsif comfort <= 2
        { you_said: "You prefer less technology",
          career_offers: tech_career ? "This career is technology-heavy" : "Limited technology required",
          match: tech_career ? :weak : :strong }
      else
        nil
      end
    when 5 # Salary
      salary_map = { "$30,000 - $40,000" => 30000, "$40,000 - $55,000" => 40000, "$55,000 - $75,000" => 55000, "$75,000+" => 75000 }
      min_salary = salary_map[value] || 0
      earning = career_attrs["earning_potential"].to_i
      { you_said: "You need at least #{value}",
        career_offers: "Mid-career salary: #{number_to_currency(earning, precision: 0)}",
        match: earning >= min_salary ? :strong : :weak }
    when 6 # Training
      training_map = { "None - I want to start now" => "no", "Up to 6 months" => "low", "6 months to 1 year" => "medium", "1 to 2 years" => "medium", "2+ years" => "high" }
      willingness = training_map[value] || "medium"
      commitment = career_attrs["commitment_level"]
      levels = %w[no low medium high]
      ok = levels.index(commitment).to_i <= levels.index(willingness).to_i
      { you_said: "You're willing to commit #{value.downcase} to training",
        career_offers: "Requires: #{career_attrs['schooling_requirements']}",
        match: ok ? :strong : :weak }
    when 8 # Values
      { you_said: "#{value} matters most to you",
        career_offers: case value
        when "Job stability"
          career_attrs["job_growth"] == "high" ? "High job growth and stability" : "Moderate job market"
        when "High earning potential"
          "Earning potential up to #{number_to_currency(career_attrs['senior_salary'], precision: 0)}"
        when "Helping others"
          career_attrs["work_style"] == "social" ? "Directly helps people" : "Indirect community impact"
        when "Creative expression"
          career_attrs["work_style"] == "creative" ? "Highly creative work" : "Some creative elements"
        when "Work-life balance"
          career_attrs["environment"] == "remote" ? "Strong remote/flexible options" : "Typical work schedule"
        end,
        match: case value
        when "Job stability" then career_attrs["job_growth"] == "high" ? :strong : :partial
        when "High earning potential" then career_attrs["earning_potential"].to_i >= 60000 ? :strong : :partial
        when "Helping others" then career_attrs["work_style"] == "social" ? :strong : :partial
        when "Creative expression" then career_attrs["work_style"] == "creative" ? :strong : :partial
        when "Work-life balance" then career_attrs["environment"] == "remote" ? :strong : :partial
        end }
    when 10 # Advancement
      importance = value.to_i
      return nil if importance <= 2
      { you_said: "Career advancement is important to you (#{value}/5)",
        career_offers: career_attrs["job_growth"] == "high" ? "Strong growth and advancement opportunities" : "Moderate advancement path",
        match: career_attrs["job_growth"] == "high" ? :strong : :partial }
    else
      nil
    end
  end
end
