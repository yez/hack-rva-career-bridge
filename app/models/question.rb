class Question < ApplicationRecord
  enum :question_type, { yes_no: "yes_no", multiple_choice: "multiple_choice", range: "range", free_text: "free_text", multiselect: "multiselect" }

  has_many :user_answers, dependent: :destroy

  validates :body, :question_type, presence: true

  default_scope { order(:position) }
end
