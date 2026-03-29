class SuggestedCareersController < ApplicationController
  before_action :ensure_user!

  def index
    @suggested_careers = current_user.suggested_careers.undecided.includes(:career).order(score: :desc)
  end

  def update
    @suggested_career = current_user.suggested_careers.find(params[:id])
    @suggested_career.update!(favorite: params[:favorite] == "true")

    respond_to do |format|
      format.json { head :no_content }
      format.turbo_stream
      format.html { redirect_to suggested_careers_path }
    end
  end
end
