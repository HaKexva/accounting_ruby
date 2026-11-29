class ApplicationController < ActionController::Base
  include Authentication
  include TrialAccount

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  # Stale login page (e.g. tab left open past session cookie life) → friendly retry.
  rescue_from ActionController::InvalidAuthenticityToken do
    redirect_to login_path, notice: "登入頁面已過期，請再試一次。"
  end
end
