class MatchingController < ApplicationController
  before_action :ensure_user!

  def show
    ensure_suggestions!
    @lines = AnswerLineGenerator.new(current_user).lines
  end

  private

  def ensure_suggestions!
    return if current_user.suggested_careers.exists?

    current_user.generate_career_suggestions!
  end
end
