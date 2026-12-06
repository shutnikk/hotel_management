class DocumentsController < ApplicationController
  before_action :authenticate_user!

  def show
    booking = Booking.includes(:guest).find(params[:booking_id])

    unless current_user.admin? || booking.guest.user_id == current_user.id
      return head :forbidden
    end

    return head :not_found unless booking.document.attached?

    response.headers["Cache-Control"] = "private, no-store"
    send_data booking.document.download,
              filename: booking.document.filename.to_s,
              type: "application/octet-stream",
              disposition: "attachment"
  end
end
