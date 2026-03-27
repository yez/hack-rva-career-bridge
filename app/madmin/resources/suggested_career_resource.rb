class SuggestedCareerResource < Madmin::Resource
  # Attributes
  attribute :id, form: false
  attribute :favorite
  attribute :created_at, form: false
  attribute :updated_at, form: false

  # Associations
  attribute :user
  attribute :career

  scope :favorited
  scope :rejected
  scope :undecided
end
