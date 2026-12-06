class RoomsController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin!, except: %i[index show]

  def index
    @filters = params.permit(:check_in, :check_out, :capacity, :room_type)
    @room_types = Room.distinct.order(:room_type).pluck(:room_type).compact
    @rooms = Room.order(:number)

    if @filters[:capacity].present?
      @rooms = @rooms.where("capacity >= ?", @filters[:capacity].to_i)
    end

    if @filters[:room_type].present?
      @rooms = @rooms.where(room_type: @filters[:room_type])
    end

    filter_by_dates
  end

  def show
    @room = Room.find(params[:id])
  end

  private

  def filter_by_dates
    return if @filters[:check_in].blank? && @filters[:check_out].blank?

    check_in = Date.iso8601(@filters[:check_in].to_s)
    check_out = Date.iso8601(@filters[:check_out].to_s)
    raise ArgumentError if check_out <= check_in

    occupied_room_ids = Booking
      .where("check_in < ? AND check_out > ?", check_out, check_in)
      .select(:room_id)

    @rooms = @rooms.where.not(id: occupied_room_ids)
  rescue ArgumentError
    @filter_error = "Укажите обе даты. Дата выезда должна быть позже даты заезда."
    @rooms = @rooms.none
  end
end
