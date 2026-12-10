require "test_helper"

class RoomTest < ActiveSupport::TestCase
  test "room number is required" do
    room = Room.new(room_type: "Стандарт", price_per_night: 3500, capacity: 2)

    assert_not room.save
    assert room.errors.added?(:number, :blank)
  end

  test "room number must be unique" do
    room = Room.create!(number: "LR14-101", room_type: "Стандарт", price_per_night: 3500, capacity: 2)
    duplicate = room.dup

    assert_not duplicate.save
    assert duplicate.errors.added?(:number, :taken, value: room.number)
  end

  test "nightly price must be positive" do
    room = Room.new(number: "LR14-102", room_type: "Стандарт", capacity: 2)

    [0, -100].each do |price|
      room.price_per_night = price

      assert_not room.save, "Номер сохранился с ценой #{price}"
      assert room.errors[:price_per_night].present?
    end
  end
end
