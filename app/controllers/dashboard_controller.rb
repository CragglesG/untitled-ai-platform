class DashboardController < ApplicationController
  def index
    @user = Current.user

    @first_visit = params[:first_visit]

    puts params
  end
end
