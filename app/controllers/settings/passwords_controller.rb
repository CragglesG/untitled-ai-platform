class Settings::PasswordsController < Settings::BaseController
  def show
    if !Current.user.unconfirmed_email.nil?
      flash.alert = "Please verify your email before updating your password."
      @email_confirmed = false
    else
      @email_confirmed = true
    end
  end

  def update
    if Current.user.update(password_params)
      redirect_to settings_profile_path, status: :see_other, notice: "Your password has successfully been updated."
    else
      render :show, status: :unprocessable_entity
    end
  end

  private
    def password_params
      params.expect(user: [ :password, :password_confirmation, :password_challenge ]).with_defaults(password_challenge: "")
    end
end
