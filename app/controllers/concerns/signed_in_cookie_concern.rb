# frozen_string_literal: true

module SignedInCookieConcern
  extend ActiveSupport::Concern

  def set_signed_in_cookie
    cookies[:is_signed_in] = {
      value: 'true',
      httponly: true,
      secure: Rails.env.production?,
      domain: Rails.env.production? ? '.circle-shop.party' : nil,
      same_site: :lax,
      path: '/'
    }
  end

  def delete_signed_in_cookie
    cookies.delete(
      :is_signed_in,
      secure: Rails.env.production?,
      domain: Rails.env.production? ? '.circle-shop.party' : nil,
      same_site: :lax,
      path: '/'
    )
  end
end
