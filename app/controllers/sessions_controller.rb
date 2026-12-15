class SessionsController < ApplicationController
  allow_unauthenticated_access only: %i[ new create create_oidc ]
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> { redirect_to new_session_path, alert: "Try again later." }

  def new
  end

  def create
    if user = User.find_by(email_address: params[:email_address])
      if !user.password_digest.present?
        redirect_to new_session_path, alert: "Please sign in with Hack Club."; return
      end
    end

    if user = User.authenticate_by(params.permit(:email_address, :password))
      start_new_session_for user
      redirect_to dashboard_path
    else
      redirect_to new_session_path, alert: "Try another email address or password."
    end
  end

  def create_oidc
    auth = request.env["omniauth.auth"]

    user = User.find_or_create_by(provider: auth["provider"], uid: auth["uid"]) do |u|
      u.first_name = auth["info"]["first_name"]
      u.last_name = auth["info"]["last_name"]
      u.email_address = auth["info"]["email"]
    end

    start_new_session_for user
    redirect_to dashboard_path
  end

  def destroy
    terminate_session
    redirect_to new_session_path, status: :see_other
  end
end
