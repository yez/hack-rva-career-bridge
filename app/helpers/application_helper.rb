module ApplicationHelper
  def goal_alignment(user_answer, career_attrs)
    question = user_answer.question
    value = user_answer.answer["value"]
    return nil if value.blank?

    case question.position
    when 1 # Where do you like to work? (indoor/outdoor scale)
      env = career_attrs["environment"]
      indoor_career = %w[office remote].include?(env)
      outdoor_career = %w[outdoors].include?(env)
      mixed_career = %w[mixed workshop].include?(env)

      env_match = case value
      when "Always Indoors", "Mostly Indoors" then indoor_career || mixed_career
      when "Indoors & Outdoors" then true
      when "Mostly Outdoors", "Always Outdoors" then outdoor_career || mixed_career
      end

      { you_said: "You prefer to work #{value.downcase}",
        career_offers: "This career is typically #{env}",
        match: env_match ? :strong : :partial }
    when 2 # Where are you willing and able to travel?
      nil # Travel preference is informational for matching, not directly comparable
    when 3 # How do you like to work? (alone vs group)
      team = career_attrs["team_size"]
      team_match = case value
      when "All by myself", "Mostly alone" then %w[alone small].include?(team)
      when "Both" then true
      when "Mostly with others", "Always in a group" then %w[small large].include?(team)
      end

      { you_said: "You prefer to work #{value.downcase}",
        career_offers: "This career typically involves #{team} team settings",
        match: team_match ? :strong : :partial }
    when 4 # How much money would make your life comfortable?
      salary_map = {
        "$19/hr $40,000/year" => 40000,
        "$24/hr $50,000/year" => 50000,
        "$29/hr $60,000/year" => 60000,
        "$34/hr $70,000/year" => 70000,
        "$38/hr $80,000/year" => 80000
      }
      min_salary = salary_map[value] || value.to_i
      earning = career_attrs["earning_potential"].to_i
      { you_said: "You want to earn at least #{value}",
        career_offers: "Mid-career salary: #{number_to_currency(earning, precision: 0)}",
        match: earning >= min_salary ? :strong : :weak }
    when 5 # What do you want most in a new career? (multiselect)
      values = value.is_a?(Array) ? value : [value]
      alignments = values.filter_map do |v|
        case v
        when "Stability"
          { label: "Stability",
            career_offers: career_attrs["job_growth"] == "high" ? "High job growth and stability" : "Moderate job market",
            match: career_attrs["job_growth"] == "high" ? :strong : :partial }
        when "Good Pay"
          { label: "Good pay",
            career_offers: "Earning potential up to #{number_to_currency(career_attrs['senior_salary'], precision: 0)}",
            match: career_attrs["earning_potential"].to_i >= 60000 ? :strong : :partial }
        when "Opportunity"
          { label: "Opportunity",
            career_offers: career_attrs["job_growth"] == "high" ? "Strong growth and advancement opportunities" : "Moderate advancement path",
            match: career_attrs["job_growth"] == "high" ? :strong : :partial }
        when "Help People", "Doing Good"
          { label: v,
            career_offers: career_attrs["work_style"] == "social" ? "Directly helps people" : "Indirect community impact",
            match: career_attrs["work_style"] == "social" ? :strong : :partial }
        when "Set Schedule", "Day Shift"
          { label: v,
            career_offers: %w[office remote].include?(career_attrs["environment"]) ? "Typical set schedule" : "Schedule may vary",
            match: %w[office remote].include?(career_attrs["environment"]) ? :strong : :partial }
        when "Overtime"
          { label: "Overtime",
            career_offers: career_attrs["work_style"] == "hands_on" ? "Overtime often available" : "Overtime opportunities vary",
            match: career_attrs["work_style"] == "hands_on" ? :strong : :partial }
        when "Travel"
          { label: "Travel",
            career_offers: career_attrs["environment"] == "outdoors" ? "Travel is part of the job" : "Mostly stationary work",
            match: career_attrs["environment"] == "outdoors" ? :strong : :partial }
        when "Comfort"
          { label: "Comfort",
            career_offers: %w[office remote].include?(career_attrs["environment"]) ? "Comfortable indoor work environment" : "Work environment may be physically demanding",
            match: %w[office remote].include?(career_attrs["environment"]) ? :strong : :partial }
        when "Challenge"
          { label: "Challenge",
            career_offers: "This career offers ongoing learning and problem-solving",
            match: :strong }
        when "Union"
          { label: "Union",
            career_offers: career_attrs["apprenticeship_available"] ? "Union apprenticeships may be available" : "Union representation varies",
            match: career_attrs["apprenticeship_available"] ? :strong : :partial }
        end
      end
      return nil if alignments.empty?

      { you_said: "You value #{alignments.map { |a| a[:label] }.join(', ').downcase}",
        career_offers: alignments.map { |a| a[:career_offers] }.uniq.join(". "),
        match: if alignments.any? { |a| a[:match] == :strong } then :strong
               elsif alignments.any? { |a| a[:match] == :partial } then :partial
               else :weak
               end }
    when 6 # What has stopped you from getting a career in Skilled Trades? (barriers)
      nil # Barriers are informational and used for resource recommendations
    when 7 # Free text skills
      nil
    else
      nil
    end
  end
end
