# frozen_string_literal: true

module SignedInCookieConcern
  extend ActiveSupport::Concern

  def set_signed_in_cookie
    cookies[:is_signed_in] = {
      value: 'true',
      httponly: true,
      secure: Rails.env.production?,
      domain: '.circle-shop.party',
      same_site: :lax,
      path: '/'
    }
  end

  def delete_signed_in_cookie
    cookies.delete(
      :is_signed_in,
      domain: '.circle-shop.party',
      path: '/',
      secure: Rails.env.production?,
      same_site: :lax
    )
  end
end
