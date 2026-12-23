class UserMailer < ApplicationMailer
  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.user_mailer.email_confirmation.subject
  #
  def email_confirmation
    @token = params[:user].generate_token_for(:email_confirmation)
    @first_name = params[:user].first_name
    mail to: params[:user].unconfirmed_email
  end

  def email_confirmation_sign_up
    @token = params[:user].generate_token_for(:email_confirmation)
    @first_name = params[:user].first_name
    @app_name = Rails.application.config.app_name
    mail to: params[:user].unconfirmed_email
  end
end
