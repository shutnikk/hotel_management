require "test_helper"

class BookingTest < ActiveSupport::TestCase
  test "rejects overlapping bookings for the same room" do
    room = Room.create!(
      number: "LR14-201", room_type: "Стандарт",
      price_per_night: 3500, capacity: 2
    )
    guest = Guest.create!(name: "Тестовый гость", email: "lr14-booking@example.com")
    arrival = Date.current + 10

    Booking.create!(
      room: room, guest: guest,
      check_in: arrival, check_out: arrival + 3
    )

    overlap = Booking.new(
      room: room, guest: guest,
      check_in: arrival + 1, check_out: arrival + 4
    )

    assert_no_difference "Booking.count" do
      assert_not overlap.save
    end
    assert_includes overlap.errors[:base], "Номер уже забронирован на эти даты"
  end
end
