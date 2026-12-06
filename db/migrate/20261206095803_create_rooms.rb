class CreateRooms < ActiveRecord::Migration[7.1]
  def change
    create_table :rooms do |t|
      t.string :number
      t.string :room_type
      t.decimal :price_per_night, precision: 8, scale: 2
      t.integer :capacity

      t.timestamps
    end
  end
end
