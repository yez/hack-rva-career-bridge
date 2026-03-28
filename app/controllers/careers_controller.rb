class CareersController < ApplicationController
  before_action :ensure_user!

  def show
    @career = Career.active.find(params[:id])
    @suggested_career = current_user.suggested_careers.find_by(career: @career)
    @resources = @career.career_resources.order(:resource_type)
    @user_answers = current_user.user_answers.includes(:question)

    if @suggested_career
      @chat = @suggested_career.find_or_create_chat!
      @message = @chat.messages.build
    end
  end
end
