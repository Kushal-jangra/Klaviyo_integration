require "test_helper"

class KlaviyoControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get klaviyo_index_url
    assert_response :success
  end
end
