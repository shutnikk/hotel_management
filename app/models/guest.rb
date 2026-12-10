class Guest < ApplicationRecord
  has_many :bookings
  accepts_nested_attributes_for :bookings, reject_if: :all_blank
  belongs_to :user, optional: true
 validates :email, presence: true, uniqueness: true,
                    format: { with: URI::MailTo::EMAIL_REGEXP }
end
