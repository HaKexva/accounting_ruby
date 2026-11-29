# frozen_string_literal: true

# Persist login across browser restarts. Without expire_after, Rails uses a
# session cookie that is cleared when the browser (or some mobile browsers)
# ends the browsing session — which felt like "leaving the page logs me out."
Rails.application.config.session_store :cookie_store,
  key: "_accounting_ruby_session",
  expire_after: 1.week,
  same_site: :lax
