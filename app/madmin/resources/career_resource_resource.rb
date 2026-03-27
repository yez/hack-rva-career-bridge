class CareerResourceResource < Madmin::Resource
  # Attributes
  attribute :id, form: false
  attribute :name
  attribute :resource_type
  attribute :details
  attribute :created_at, form: false
  attribute :updated_at, form: false

  # Associations
  attribute :career

  def self.display_name(record) = record.name
end
