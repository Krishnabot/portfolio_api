require "test_helper"

class Admin::SocialLinksControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get admin_social_links_index_url
    assert_response :success
  end

  test "should get new" do
    get admin_social_links_new_url
    assert_response :success
  end

  test "should get create" do
    get admin_social_links_create_url
    assert_response :success
  end

  test "should get edit" do
    get admin_social_links_edit_url
    assert_response :success
  end

  test "should get update" do
    get admin_social_links_update_url
    assert_response :success
  end

  test "should get destroy" do
    get admin_social_links_destroy_url
    assert_response :success
  end
end
