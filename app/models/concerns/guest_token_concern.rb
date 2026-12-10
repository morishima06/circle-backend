# frozen_string_literal: true

module GuestTokenConcern
  extend ActiveSupport::Concern

  private

  def guest_token
    cookies.encrypted[:guest_token]
  end

  def delete_guest_token
    cookies.delete(:guest_token)
  end

  def ensure_guest_token
    token = guest_token

    if token.present?
      refresh_guest_token(token)
    else
      create_guest_token
    end
  end

  def create_guest_token
    token = SecureRandom.urlsafe_base64(32)
    set_guest_token(token)
    token
  end

  def refresh_guest_token(token)
    set_guest_token(token)
  end

  def extend_guest_token_expiry
    token = guest_token
    refresh_guest_token(token) if token.present?
  end

  def set_guest_token(token)
    cookies.encrypted[:guest_token] = {
      value: token,
      expires: 30.days.from_now,
      httponly: true,
      secure: Rails.env.production?,
      domain: Rails.env.production? ? '.circle-shop.party' : nil,
      same_site: :lax,
      path: '/'
    }
  end
end
