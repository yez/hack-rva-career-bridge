class SuggestedCareer < ApplicationRecord
  belongs_to :user
  belongs_to :career

  scope :favorited, -> { where(favorite: true) }
  scope :rejected, -> { where(favorite: false) }
  scope :undecided, -> { where(favorite: nil) }

  validates :user_id, uniqueness: { scope: :career_id }
end
