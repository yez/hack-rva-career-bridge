class CareersController < ApplicationController
  before_action :authenticate_user!

  def show
    @career = Career.find(params[:id])
    @suggested_career = current_user.suggested_careers.find_by(career: @career)
    @resources = @career.career_resources.order(:resource_type)
    @user_answers = current_user.user_answers.includes(:question)
  end
end
