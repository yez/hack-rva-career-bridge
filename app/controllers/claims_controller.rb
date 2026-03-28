class ClaimsController < ApplicationController
  before_action :ensure_user!
  before_action :redirect_if_claimed

  def new
  end

  def update
    if current_user.update(claim_params.merge(guest: false))
      bypass_sign_in(current_user)
      redirect_to matches_path, notice: "Progress saved. Your account is ready whenever you are."
    else
      flash.now[:alert] = "We couldn't save your progress yet. Please fix the errors below."
      render :new, status: :unprocessable_entity
    end
  end

  private

  def redirect_if_claimed
    return if current_user.guest?

    redirect_to matches_path, notice: "Your account is already saved."
  end

  def claim_params
    params.require(:user).permit(:email, :password, :password_confirmation)
  end
end
