class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  scope :admins, -> { where(admin: true) }

  has_many :user_answers, dependent: :destroy
  has_many :suggested_careers, dependent: :destroy
  has_many :careers, through: :suggested_careers

  def generate_career_suggestions!
    CareerMatcher.new(self).match!
  end

  def quiz_completed?
    user_answers.any?
  end
end
