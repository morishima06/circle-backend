# frozen_string_literal: true

module CartConcern
  extend ActiveSupport::Concern

  def current_cart
    customer = current_customer

    cart =
      if customer
        customer.cart
      elsif guest_token.present?
        Cart.find_by(guest_token:)
      end

    return nil unless cart

    if cart.expired?
      delete_guest_token if guest_token.present? && !customer
      return nil
    end

    cart
  end

  def create_cart!
    if current_customer
      current_customer.create_cart!
    else
      token = ensure_guest_token

      Cart.create!(
        guest_token: token
      )
    end
  end
end
