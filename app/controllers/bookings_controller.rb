class BookingsController < ApplicationController
  def index
  end

  def new
    @booking = Booking.new(room_id: params[:room_id])
    load_form_options
  end

  def create
    @booking = Booking.new(booking_params)

    if @booking.save
      redirect_to new_booking_path, notice: "Бронирование создано.", status: :see_other
    else
      load_form_options
      render :new, status: :unprocessable_entity
    end
  end

  private

  def load_form_options
    @rooms = Room.order(:number)
    @guests = Guest.order(:name)
  end

  def booking_params
    params.require(:booking).permit(:room_id, :guest_id, :check_in, :check_out)
  end
end
