class SignUpController < ApplicationController
  allow_unauthenticated_access
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> { redirect_to sign_up_path, alert: "Too many requests. Please try again later." }

  def index
  end

  def create
    if user = User.new(params.permit(:first_name, :last_name, :email_address, :password, :password_confirmation))
      if user.save
        start_new_session_for user
        redirect_to dashboard_path( :first_visit => 1 )
      else
        redirect_to sign_up_path, alert: "An error occurred while signing you up. Please try again later."
      end
    end
  end
end
