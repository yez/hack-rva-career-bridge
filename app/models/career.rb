class Career < ApplicationRecord
  has_many :suggested_careers, dependent: :destroy
  has_many :career_resources, dependent: :destroy

  validates :name, presence: true, uniqueness: true
end
