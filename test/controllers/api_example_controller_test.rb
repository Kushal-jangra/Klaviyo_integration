require "test_helper"

class ApiExampleControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get api_example_index_url
    assert_response :success
  end
end
