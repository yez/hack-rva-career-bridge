class MatchesController < ApplicationController
  before_action :authenticate_user!

  def index
    @matches = current_user.suggested_careers
      .favorited
      .includes(:career)
      .sort_by { |sc| -(sc.career.career_attributes["earning_potential"] || 0) }
  end
end
