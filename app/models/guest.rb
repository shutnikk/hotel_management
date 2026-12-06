class Guest < ApplicationRecord
  has_many :bookings
  belongs_to :user, optional: true
 validates :email, presence: true, uniqueness: true,
                    format: { with: URI::MailTo::EMAIL_REGEXP }
end
