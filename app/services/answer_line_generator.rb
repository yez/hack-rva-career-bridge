class AnswerLineGenerator
  LINE_COUNT = 3
  MAX_LINE_LENGTH = 96

  def initialize(user)
    @user = user
  end

  def lines
    return fallback_lines if answer_pairs.empty?

    ai_lines = generate_ai_lines
    return normalize_lines(ai_lines) if valid_lines?(ai_lines)

    fallback_lines
  end

  private

  def generate_ai_lines
    chat = RubyLLM.chat
    response = chat.ask(prompt)
    parse_lines(response&.content)
  rescue StandardError => e
    Rails.logger.info("AnswerLineGenerator AI failure: #{e.class} #{e.message}")
    nil
  end

  def prompt
    <<~PROMPT
      You are powering a short AI matching animation. Return ONLY a JSON array of exactly 3 strings.
      Each string must be a single line in this exact style: "Q: <short question> A: <short answer>".
      Keep each line under #{MAX_LINE_LENGTH} characters. Do not add extra text.

      User answers:
      #{answer_pairs.map { |pair| "- #{pair}" }.join("\n")}
    PROMPT
  end

  def parse_lines(content)
    return content if content.is_a?(Array)
    return nil if content.blank?

    JSON.parse(content)
  rescue JSON::ParserError, TypeError
    nil
  end

  def valid_lines?(lines)
    lines.is_a?(Array) && lines.size == LINE_COUNT && lines.all? { |line| line.is_a?(String) && line.present? }
  end

  def normalize_lines(lines)
    lines.map { |line| line.to_s.squish.truncate(MAX_LINE_LENGTH) }
  end

  def answer_pairs
    @answer_pairs ||= begin
      answers = @user.user_answers.includes(:question).select do |ua|
        ua.answer.is_a?(Hash) && ua.answer["value"].present?
      end

      answers.sort_by { |ua| ua.question.position.to_i }.map do |ua|
        value = ua.answer["value"]
        value = value.join(", ") if value.is_a?(Array)
        "Q: #{ua.question.body} A: #{value}"
      end
    end
  end

  def fallback_lines
    lines = answer_pairs.last(LINE_COUNT)
    lines = default_lines if lines.empty?
    pad_lines(lines).map { |line| line.to_s.squish.truncate(MAX_LINE_LENGTH) }
  end

  def pad_lines(lines)
    padded = lines.dup
    while padded.size < LINE_COUNT
      padded << default_lines[padded.size]
    end
    padded.first(LINE_COUNT)
  end

  def default_lines
    [
      "Q: What feels right? A: A career that fits my life.",
      "Q: What matters most? A: Stability, growth, and good pay.",
      "Q: What do I need? A: A clear path forward in RVA."
    ]
  end
end
