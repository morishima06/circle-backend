# frozen_string_literal: true

class ApplicationController < ActionController::API
  # include AuthConcern
  include ActionController::Cookies
  include ErrorHandlers
  include GuestTokenConcern

  include Devise::Controllers::Helpers

  include SignedInCookieConcern

  include ActionController::RequestForgeryProtection
  # protect_from_forgery with: :null_session
  # protect_from_forgery with: :exception

  include CartConcern
  include OrderConcern

  protect_from_forgery with: :exception
  before_action :set_csrf_token

  private

  def frontend_url
    ENV.fetch('FRONTEND_URL')
  end

  def set_csrf_token
    cookies['CSRF-TOKEN'] = {
      value: form_authenticity_token,
      httponly: false,
      same_site: Rails.env.production? ? :none : :lax,
      secure: Rails.env.production?
    }
  end

  Rails.logger.info("RAILS_ENV=#{Rails.env}")
  Rails.logger.info("PRODUCTION?=#{Rails.env.production?}")
  Rails.logger.info("SESSION_OPTIONS=#{Rails.application.config.session_options.inspect}")
end
