class GuestsController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin!

  def index
    @guests = Guest.order(:name)
  end

  def new
    @guest = Guest.new
    prepare_form
  end

  def create
    @guest = Guest.new(guest_params)

    if @guest.save
      redirect_to guests_path, notice: "Гость и указанные бронирования сохранены.", status: :see_other
    else
      prepare_form
      render :new, status: :unprocessable_entity
    end
  end

  private

  def prepare_form
    @rooms = Room.order(:number)
    [2 - @guest.bookings.size, 0].max.times { @guest.bookings.build }
  end

  def guest_params
    params.require(:guest).permit(
      :name, :email, :phone,
      bookings_attributes: %i[room_id check_in check_out]
    )
  end
end
