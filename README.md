# Acme Widget Co - Shopping Basket

This is a Ruby implementation of a shopping basket system for Acme Widget Co.

## Overview

The system provides a basket that:
- Is initialized with a product catalog, delivery charge rules, and offers
- Has an `add` method that takes a product code as a parameter
  - Returns `true` if the product was added successfully
  - Returns `false` and displays an error message if the product doesn't exist
- Has a `total` method that returns the total cost of the basket, taking into account delivery charges and offers

## Code Structure

The implementation uses several design patterns and principles:

- **Separation of Concerns**: Each class has a specific responsibility (product catalog, delivery rules, offers, basket)
- **Dependency Injection**: All dependencies are injected into classes, making them easy to test and extend
- **Strategy Pattern**: Offers are implemented using the strategy pattern, allowing for different types of offers to be easily added
- **Small Interfaces**: Classes have minimal public interfaces that do exactly what they need to do
- **Single Responsibility Principle**: Each class has one job and does it well

## Classes

- `ProductCatalog`: Manages product information and pricing
- `DeliveryCalculator`: Calculates delivery charges based on order value
- `OfferRule`: Abstract base class for implementing offer rules
- `Offers::BuyOneGetOneHalfPrice`: Specific implementation of the "buy one get second half price" offer
- `Basket`: Main class that brings everything together to calculate the final price

## Running the Application

### Running the Example Script

To run the example script that demonstrates all test cases:

```
ruby lib/main.rb
```

### Using the Code in Interactive Console

You can also test the code interactively using IRB:

```
# Start IRB with the basket file loaded
irb -r ./lib/basket

# Then in IRB, set up and use a basket:
require_relative 'lib/offers/buy_one_get_one_half_price'

# Create basket with default configuration
catalog = ProductCatalog.default
delivery = DeliveryCalculator.default
red_offer = Offers::BuyOneGetOneHalfPrice.new('R01')
basket = Basket.new(catalog, delivery, [red_offer])

# Add items and check total
basket.add('B01')
basket.add('G01')
basket.total  # Should return 37.85
```

## Running the Tests

Tests are implemented using RSpec:

```
bundle install
rspec
```

## Example Baskets

The implementation correctly handles the example baskets from the requirements:

1. B01, G01 = $37.85
2. R01, R01 = $54.38
3. R01, G01 = $60.85
4. B01, B01, R01, R01, R01 = $98.28

## Extending the System

The system is designed to be easily extended:

- To add new products, update the `ProductCatalog.default` method
- To add new delivery rules, update the `DeliveryCalculator.default` method
- To add new offer types, create a new class that inherits from `OfferRule`
