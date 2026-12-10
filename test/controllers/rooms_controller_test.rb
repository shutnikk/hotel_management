require "test_helper"

class RoomsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  test "signed-in guest sees rooms on the index page" do
    user = User.create!(
      email: "lr14-rooms@example.com",
      password: "test-password-14",
      role: "guest"
    )
    room = Room.create!(
      number: "LR14-301", room_type: "Стандарт",
      price_per_night: 3500, capacity: 2
    )

    sign_in user
    get rooms_url

    assert_response :success
    assert_select "h2", text: "Номер #{room.number}"
  end
end
