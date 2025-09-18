# frozen_string_literal: true
require_relative 'product_catalog'
require_relative 'delivery_calculator'
require_relative 'offers/buy_one_get_one_half_price'

class Basket
  def initialize(catalog = ProductCatalog.default, 
                 delivery_calculator = DeliveryCalculator.default,
                 offer_rules = [])
    @catalog = catalog
    @delivery_calculator = delivery_calculator
    @offer_rules = offer_rules
    @items = []
  end

  def add(product_code)
    begin
      @catalog.price(product_code)
      @items << product_code
      true
    rescue ArgumentError => e
      puts "Error: #{e.message}. This product is not part of the catalog."
      false
    end
  end

  def total
    subtotal = calculate_subtotal
    discount = apply_offers
    delivery = calculate_delivery(subtotal - discount)

    (subtotal - discount + delivery).round(2)
  end

  private

  def calculate_subtotal
    @items.sum { |item| @catalog.price(item) }
  end

  def apply_offers
    @offer_rules.sum { |rule| rule.apply(@items, @catalog) }
  end

  def calculate_delivery(amount)
    @delivery_calculator.calculate(amount)
  end
end
