class Guest < ApplicationRecord
  has_many :bookings
 validates :email, presence: true, uniqueness: true,
                    format: { with: URI::MailTo::EMAIL_REGEXP }
end
