rooms = [
  ["101", "Стандарт", 3500, 2],
  ["102", "Семейный", 5200, 4],
  ["103", "Одноместный", 2800, 1],
  ["104", "Делюкс", 6500, 2],
  ["105", "Люкс", 8500, 3]
].map do |number, room_type, price, capacity|
  Room.find_or_create_by!(number: number) do |room|
    room.room_type = room_type
    room.price_per_night = price
    room.capacity = capacity
  end
end

guests = [
  ["Анна Иванова", "anna@example.com", "+7 000 000-00-01"],
  ["Иван Петров", "ivan@example.com", "+7 000 000-00-02"],
  ["Мария Смирнова", "maria@example.com", "+7 000 000-00-03"]
].map do |name, email, phone|
  Guest.find_or_create_by!(email: email) do |guest|
    guest.name = name
    guest.phone = phone
  end
end

[0, 1].each do |index|
  Booking.find_or_create_by!(room: rooms[index], guest: guests[index]) do |booking|
    booking.check_in = Date.current + index + 1
    booking.check_out = booking.check_in + 2
    booking.status = "confirmed"
  end
end
