class CareerAdminResource < Madmin::Resource
  model Career

  # Attributes
  attribute :id, form: false
  attribute :name
  attribute :description
  attribute :active
  attribute :career_attributes
  attribute :created_at, form: false
  attribute :updated_at, form: false

  # Associations
  attribute :suggested_careers
  attribute :career_resources

  # Scopes
  scope :active

  def self.display_name(record) = record.name
end
