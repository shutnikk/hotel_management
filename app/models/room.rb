class Room < ApplicationRecord
  has_many :bookings
  has_many_attached :photos
  validates :number, presence: true, uniqueness: true
  validates :price_per_night, numericality: { greater_than: 0 }
  validates :capacity, numericality: { only_integer: true, greater_than: 0 }
end
