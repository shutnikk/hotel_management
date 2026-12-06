class GuestsController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin!

  def index
    @guests = Guest.order(:name)
  end
end
