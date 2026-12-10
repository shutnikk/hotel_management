class BookingsController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin!, except: :index
  before_action :find_booking, only: %i[edit update]

  def index
    bookings =
      if current_user.admin?
        Booking.all
      else
        current_user.guest&.bookings || Booking.none
      end

    @bookings = bookings.includes(:room, :guest).order(check_in: :desc)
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

  def edit
    load_form_options
  end

  def update
    if @booking.update(booking_params)
      redirect_to bookings_path, notice: "Бронирование обновлено.", status: :see_other
    else
      load_form_options
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def find_booking
    @booking = Booking.find(params[:id])
  end

  def load_form_options
    @rooms = Room.order(:number)
    @guests = Guest.order(:name)
  end

  def booking_params
    attributes = params.require(:booking).permit(
      :room_id, :guest_id, :check_in, :check_out, :document,
      guest_attributes: %i[name email phone]
    )

    attributes.delete(:guest_attributes) if attributes[:guest_id].present? || action_name == "update"
    attributes
  end
end
