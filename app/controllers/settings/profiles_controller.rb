class Settings::ProfilesController < Settings::BaseController
  def show
    if !Current.user.unconfirmed_email.nil?
      flash.alert = "Please verify your email before updating your profile."
      @email_confirmed = false
    else
      @email_confirmed = true
    end
  end

  def update
    if Current.user.update(profile_params)
      redirect_to settings_profile_path, status: :see_other, notice: "Your profile has been successfully updated."
    else
      render :show, status: :unprocessable_entity
    end
  end

  private
    def profile_params
      params.expect(user: [ :first_name, :last_name ])
    end
end
