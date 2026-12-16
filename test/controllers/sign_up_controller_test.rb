require "test_helper"

class SignUpControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get sign_up_url
    assert_response :success
  end

  test "should create user" do
    post sign_up_create_url, params: { first_name: "test", last_name: "mctest", email_address: "test@example.com", password: "mypassword", password_confirmation: "mypassword" }

    assert_response :success
    assert_redirected_to dashboard_path(first_visit: 1)
  end
end
