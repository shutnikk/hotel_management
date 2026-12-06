class RoomPhotosController < ApplicationController
  IMAGE_TYPES = %w[image/jpeg image/png image/webp].freeze
  before_action :authenticate_user!, only: :create
  before_action :require_admin!, only: :create

  def create
    room = Room.find(params[:room_id])
    uploads = Array(params[:photos]).reject(&:blank?)

    valid_uploads = uploads.present? && uploads.all? do |file|
      file.is_a?(ActionDispatch::Http::UploadedFile) &&
        IMAGE_TYPES.include?(file.content_type) &&
        file.size.between?(1, 5.megabytes)
    end

    unless valid_uploads
      redirect_to room_path(room), alert: "Выберите фотографии JPEG, PNG или WebP до 5 МБ каждая.", status: :see_other
      return
    end

    if room.photos.attach(uploads)
      redirect_to room_path(room), notice: "Фотографии добавлены.", status: :see_other
    else
      redirect_to room_path(room), alert: "Не удалось сохранить фотографии.", status: :see_other
    end
  end
  def show
    room = Room.find(params[:room_id])
    photo = room.photos.attachments.find(params[:id])

    return head :not_found unless IMAGE_TYPES.include?(photo.blob.content_type)

    send_data photo.blob.download,
              filename: photo.blob.filename.to_s,
              type: photo.blob.content_type,
              disposition: "inline"
  end
end
