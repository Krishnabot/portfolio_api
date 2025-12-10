class ApplicationController < ActionController::Base
  helper_method :current_admin_user

  private

  def current_admin_user
    @current_admin_user ||= AdminUser.find_by(id: session[:admin_user_id]) if session[:admin_user_id]
  end

  def authenticate_admin!
    redirect_to admin_login_path, alert: "You must be logged in to access this area." unless current_admin_user
  end
end
