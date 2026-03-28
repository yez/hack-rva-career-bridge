class Career < ApplicationRecord
  has_many :suggested_careers, dependent: :destroy
  has_many :career_resources, dependent: :destroy

  scope :active, -> { where(active: true) }

  validates :name, presence: true, uniqueness: true
end
