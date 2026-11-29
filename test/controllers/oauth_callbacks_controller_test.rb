# frozen_string_literal: true

require "test_helper"

class OauthCallbacksControllerTest < ActionDispatch::IntegrationTest
  test "authenticity failure uses notice instead of red alert" do
    get oauth_failure_path, params: { message: "authenticity_error" }
    assert_redirected_to login_path
    assert_equal "登入頁面已過期，請再試一次。", flash[:notice]
    assert_nil flash[:alert]
  end

  test "other oauth failures still use alert" do
    get oauth_failure_path, params: { message: "access_denied" }
    assert_redirected_to login_path
    assert_equal "登入失敗：access_denied", flash[:alert]
    assert_nil flash[:notice]
  end
end
