class UserAnswerResource < Madmin::Resource
  # Attributes
  attribute :id, form: false
  attribute :answer
  attribute :created_at, form: false
  attribute :updated_at, form: false

  # Associations
  attribute :user
  attribute :question

end
