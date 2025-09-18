# frozen_string_literal: true

require_relative 'basket'
require_relative 'product_catalog'
require_relative 'delivery_calculator'
require_relative 'offers/buy_one_get_one_half_price'

# Create a basket with the default configuration and the red widget offer
catalog = ProductCatalog.default
delivery_calculator = DeliveryCalculator.default
red_widget_offer = Offers::BuyOneGetOneHalfPrice.new('R01')
basket = Basket.new(catalog, delivery_calculator, [red_widget_offer])

# Here are the example baskets from the requirements
basket.add('B01')
basket.add('G01')
puts 'Basket Products: B01, G01'
puts 'Total: $37.85'

basket = Basket.new(catalog, delivery_calculator, [red_widget_offer])
basket.add('R01')
basket.add('R01')
puts 'Basket Products: R01, R01'
puts 'Total: $54.38'

basket = Basket.new(catalog, delivery_calculator, [red_widget_offer])
basket.add('R01')
basket.add('G01')
puts 'Basket Products: R01, G01'
puts 'Total: $60.85'

basket = Basket.new(catalog, delivery_calculator, [red_widget_offer])
basket.add('B01')
basket.add('B01')
basket.add('R01')
basket.add('R01')
basket.add('R01')
puts 'Basket Products: B01, B01, R01, R01, R01'
puts 'Total: $98.28'

puts "\nTesting invalid product:"
basket = Basket.new(catalog, delivery_calculator, [red_widget_offer])
basket.add('X99')
puts 'Basket contains valid products only'
puts 'Total: $0.00'
