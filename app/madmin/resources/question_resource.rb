class QuestionResource < Madmin::Resource
  # Attributes
  attribute :id, form: false
  attribute :body
  attribute :question_type
  attribute :options
  attribute :position
  attribute :created_at, form: false
  attribute :updated_at, form: false

  # Associations
  attribute :user_answers

  def self.display_name(record) = record.body.truncate(50)

  def self.default_sort_column = "position"

  def self.default_sort_direction = "asc"
end
