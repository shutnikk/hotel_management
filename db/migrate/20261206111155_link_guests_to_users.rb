class LinkGuestsToUsers < ActiveRecord::Migration[7.1]
  def change
    add_reference :guests, :user, foreign_key: true, index: { unique: true }
  end
end
