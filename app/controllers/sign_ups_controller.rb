class SignUpsController < ApplicationController
  unauthenticated_access_only
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> { redirect_to sign_up_path, alert: "Too many requests. Please try again later." }

  def show
    @user = User.new
  end

  def create
    @user = User.new(sign_up_params)
    if @user.save
      UserMailer.with(user: @user).email_confirmation_sign_up.deliver_later
      start_new_session_for @user
      redirect_to dashboard_path(first_visit: 1), status: :see_other, notice: "Thank you for signing up to #{t("app_name")}. We've sent a verification email to #{@user.unconfirmed_email}. Please verify to begin."
    else
      render :show, status: :unprocessable_entity
    end
  end

  private
    def sign_up_params
      params.expect(user: [ :first_name, :last_name, :unconfirmed_email, :password, :password_confirmation ])
    end
end
