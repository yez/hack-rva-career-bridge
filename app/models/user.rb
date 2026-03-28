class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  scope :admins, -> { where(admin: true) }

  has_many :user_answers, dependent: :destroy
  has_many :suggested_careers, dependent: :destroy
  has_many :careers, through: :suggested_careers

  def self.create_guest!
    loop do
      guest_email = "guest-#{SecureRandom.uuid}@example.local"
      guest_password = SecureRandom.base58(24)
      user = create(email: guest_email, password: guest_password, guest: true)
      return user if user.persisted?
      raise ActiveRecord::RecordInvalid, user unless user.errors.added?(:email, :taken)
    end
  end

  def generate_career_suggestions!
    CareerMatcher.new(self).match!
  end

  def quiz_completed?
    user_answers.any?
  end
end
