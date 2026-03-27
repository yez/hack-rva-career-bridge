class UserResource < Madmin::Resource
  # Attributes
  attribute :id, form: false
  attribute :email
  attribute :admin
  attribute :created_at, form: false
  attribute :updated_at, form: false

  # Associations
  attribute :user_answers
  attribute :suggested_careers
  attribute :careers

  # Scopes
  scope :admins

  def self.display_name(record) = record.email

  def self.default_sort_column = "created_at"

  def self.default_sort_direction = "desc"
end
