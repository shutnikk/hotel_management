Rails.application.routes.draw do
  devise_for :users

  root "pages#home"
  get "pages/home"
  get "pages/about"
  get "pages/contact"

  resources :rooms
  resources :guests
  resources :bookings

  get "up" => "rails/health#show", as: :rails_health_check
  get "rooms/:room_id/photos/:id", to: "room_photos#show", as: :room_photo
  get "bookings/:booking_id/document", to: "documents#show", as: :booking_document
  post "rooms/:room_id/photos", to: "room_photos#create", as: :room_photos
end
