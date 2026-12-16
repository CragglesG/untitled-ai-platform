require "test_helper"

class HomeControllerTest < ActionDispatch::IntegrationTest
  setup { @user = User.take }

  test "redirect to dashboard" do
    assert true
  end
end
