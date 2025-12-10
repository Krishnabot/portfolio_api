class Admin::SessionsController < ApplicationController
  def new
  end

  def create
    user = AdminUser.find_by(email: params[:email])
    if user && user.authenticate(params[:password])
      session[:admin_user_id] = user.id
      redirect_to admin_root_path, notice: "Logged in successfully."
    else
      flash.now[:alert] = "Invalid email or password."
      render :new
    end
  end

  def destroy
    session[:admin_user_id] = nil
    redirect_to admin_login_path, notice: "Logged out."
  end
end
