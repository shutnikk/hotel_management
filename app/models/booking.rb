class Booking < ApplicationRecord
  belongs_to :room
  belongs_to :guest

  validate :check_out_after_check_in

  private

  def check_out_after_check_in
    return if check_in.blank? || check_out.blank?

    if check_out <= check_in
      errors.add(:check_out, "должна быть позже даты заезда")
    end
  end
end
