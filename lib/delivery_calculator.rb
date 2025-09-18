# frozen_string_literal: true

class DeliveryCalculator
  def initialize(rules)
    @rules = rules.sort_by { |threshold, _| -threshold }
  end

  def calculate(subtotal)
    @rules.each do |threshold, charge|
      return charge if subtotal >= threshold
    end

    @rules.last[1]
  end

  def self.default
    new(
      0 => 4.95,
      50 => 2.95,
      90 => 0
    )
  end
end
