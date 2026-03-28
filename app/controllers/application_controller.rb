class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes

  protected

  def ensure_user!
    return if user_signed_in?

    guest_user = User.create_guest!
    sign_in(guest_user)
  end

  def after_sign_in_path_for(resource)
    resource.quiz_completed? ? matches_path : quiz_path
  end

  def after_sign_up_path_for(resource)
    quiz_path
  end
end
