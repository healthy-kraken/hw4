class SessionsController < ApplicationController
  def new
  end

  def create
    @user = User.find_by({ "email" => params["email"] })

    if @user.nil?
      flash["notice"] = "Email doesn't exist."
      redirect_to "/login"
    elsif !BCrypt::Password.new(@user["password"]).is_password?(params["password"])
      flash["notice"] = "Password is incorrect."
      redirect_to "/login"
    else
      session["user_id"] = @user["id"]
      flash["notice"] = "Welcome, #{@user["username"]}!"
      redirect_to "/places"
    end
  end

  def destroy
    session["user_id"] = nil
    redirect_to "/login"
  end
end
  