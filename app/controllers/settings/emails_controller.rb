class Settings::EmailsController < Settings::BaseController
  def show
    if !flash.alert.nil? && flash.alert.include?("verify your email")
      flash.alert = nil
    end
  end

  def update
    if User.find_by(email_address: params[:unconfirmed_email])
      render :show, status: :unprocessable_entity, alert: "This email address is already in use. Please use another email address."
    elsif Current.user.update(email_params)
      UserMailer.with(user: Current.user).email_confirmation.deliver_later
      redirect_to settings_email_path, status: :see_other, notice: "We've sent a verification email to #{Current.user.unconfirmed_email}."
    else
      render :show, status: :unprocessable_entity
    end
  end

  private
    def email_params
      params.expect(user: [ :password_challenge, :unconfirmed_email ]).with_defaults(password_challenge: "")
    end
end
