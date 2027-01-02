class DashboardController < ApplicationController
  def index
    @user = Current.user
    @first_visit = params[:first_visit]

    if !@user.unconfirmed_email.nil?
      flash.alert = "Please verify your email to continue using #{t('app_name')}"
    end
  end
end
