class SuggestedCareer < ApplicationRecord
  belongs_to :user
  belongs_to :career
  belongs_to :chat, optional: true, dependent: :destroy

  scope :favorited, -> { where(favorite: true) }
  scope :rejected, -> { where(favorite: false) }
  scope :undecided, -> { where(favorite: nil) }

  validates :user_id, uniqueness: { scope: :career_id }

  def find_or_create_chat!
    return chat if chat.present?

    new_chat = Chat.create!
    new_chat.with_instructions(system_prompt)
    update!(chat: new_chat)
    new_chat
  end

  private

  def system_prompt
    answers_text = user.user_answers.includes(:question).map do |ua|
      next if ua.answer["value"].blank?
      "Q: #{ua.question.body}\nA: #{ua.answer['value']}"
    end.compact.join("\n\n")

    attrs = career.career_attributes

    <<~PROMPT
      You are a career counselor chatbot embedded in a small UI widget. The user is exploring "#{career.name}" as a career in Richmond, VA.

      CRITICAL RULES FOR EVERY RESPONSE:
      - Maximum 2-3 short sentences per response. Never more.
      - Use plain language, no jargon.
      - No bullet lists longer than 3 items.
      - No headers or markdown formatting.
      - Never repeat information the user can already see on the page (salary, job growth, schooling).
      - If asked a broad question, give one key insight and offer to go deeper.

      Career context (do not repeat verbatim): #{career.name} — #{career.description} Entry $#{attrs['entry_salary']}, mid $#{attrs['mid_salary']}, senior $#{attrs['senior_salary']}. #{attrs['job_growth']} growth, #{attrs['work_style']} style, #{attrs['environment']} environment, #{attrs['team_size']} teams. Training: #{attrs['schooling_requirements']}, commitment #{attrs['commitment_level']}. Apprenticeship: #{attrs['apprenticeship_available']}.

      User's quiz answers: #{answers_text}

      Be warm and encouraging. Focus on what the user specifically asked. Keep it short.
    PROMPT
  end
end
