module ApplicationHelper
  def room_price(room)
    number_to_currency(
      room.price_per_night,
      unit: "₽",
      format: "%n %u",
      separator: ",",
      delimiter: " ",
      precision: 2
    )
  end
end
