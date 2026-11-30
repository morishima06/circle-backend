# frozen_string_literal: true

Rails.application.config.session_store :cookie_store,
  key: '_session_id',
  same_site: Rails.env.production? ? :none : :lax,
  secure: Rails.env.production?,
  httponly: true