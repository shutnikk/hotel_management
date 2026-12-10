class Booking < ApplicationRecord
  belongs_to :room
  belongs_to :guest
  accepts_nested_attributes_for :guest, reject_if: :all_blank
  has_one_attached :document
  before_validation :set_default_status, on: :create
  validates :check_in, :check_out, presence: true, on: :create
  validate :check_out_after_check_in
  validate :validate_document
  before_save :ensure_room_is_available

  private
  def validate_document
    return unless document.attached?

    if document.blob.content_type != "application/pdf"
      errors.add(:document, "должен быть в формате PDF")
    end

    if document.blob.byte_size > 5.megabytes
      errors.add(:document, "должен быть не больше 5 МБ")
    end
  end
  def set_default_status
    self.status = "pending" if status.blank?
  end

  def check_out_after_check_in
    return if check_in.blank? || check_out.blank?

    if check_out <= check_in
      errors.add(:check_out, "должна быть позже даты заезда")
    end
  end

  def ensure_room_is_available
    return if check_in.blank? || check_out.blank?

    Room.lock.find(room_id)

    overlap = Booking.where(room_id: room_id)
                     .where.not(id: id)
                     .where("check_in < ? AND check_out > ?", check_out, check_in)
                     .exists?

    if overlap
      errors.add(:base, "Номер уже забронирован на эти даты")
      throw :abort
    end
  end
end
