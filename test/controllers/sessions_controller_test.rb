# frozen_string_literal: true

require "test_helper"

class SessionsControllerTest < ActionDispatch::IntegrationTest
  test "login page renders" do
    get login_path
    assert_response :success
    assert_includes response.body, "記帳"
    assert_includes response.body, "登入"
    assert_includes response.body, "mailto:ray120424@gmail.com"
    assert_includes response.body, "聯絡方式"
    if GoogleOauth.configured?
      assert_includes response.body, "使用 Google 登入"
      assert_includes response.body, "/auth/google_oauth2"
    end
  end

  test "trial login sets session in test" do
    post trial_login_path
    assert_redirected_to root_path
    follow_redirect!
    assert_response :success
  end

  test "logout clears session" do
    post trial_login_path
    delete logout_path
    assert_redirected_to login_path
  end

  test "session cookie is configured to persist for one week" do
    assert_equal ActionDispatch::Session::CookieStore, Rails.application.config.session_store
    assert_equal 1.week, Rails.application.config.session_options[:expire_after]
  end

  test "stale authenticity token on trial login redirects without red alert" do
    ActionController::Base.allow_forgery_protection = true
    begin
      post trial_login_path, params: { authenticity_token: "stale-token" }
      assert_redirected_to login_path
      assert_equal "登入頁面已過期，請再試一次。", flash[:notice]
      assert_nil flash[:alert]
    ensure
      ActionController::Base.allow_forgery_protection = false
    end
  end
end
