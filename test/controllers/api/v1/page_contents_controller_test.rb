require "test_helper"

class Api::V1::PageContentsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get api_v1_page_contents_index_url
    assert_response :success
  end
end
