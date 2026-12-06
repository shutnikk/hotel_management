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
end
