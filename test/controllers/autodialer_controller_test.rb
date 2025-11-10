require "test_helper"

class AutodialerControllerTest < ActionDispatch::IntegrationTest
  test "should get start" do
    get autodialer_start_url
    assert_response :success
  end
end
