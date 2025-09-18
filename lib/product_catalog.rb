# frozen_string_literal: true

class ProductCatalog
  def initialize(products = {})
    @products = products
  end

  def price(product_code)
    product = @products[product_code]
    raise ArgumentError, "Unknown product code: #{product_code}" unless product

    product
  end

  def self.default
    new(
      'R01' => 32.95,
      'G01' => 24.95,
      'B01' => 7.95
    )
  end
end
