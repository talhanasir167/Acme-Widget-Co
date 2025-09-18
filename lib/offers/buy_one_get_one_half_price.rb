# frozen_string_literal: true

require_relative '../offer_rule'

module Offers
  class BuyOneGetOneHalfPrice < OfferRule
    def initialize(product_code)
      @product_code = product_code
    end

    def apply(items, catalog)
      applicable_items = items.select { |code| code == @product_code }
      pairs_count = applicable_items.size / 2

      discount = 0
      pairs_count.times do
        discount += catalog.price(@product_code) / 2.0
      end

      discount
    end
  end
end
