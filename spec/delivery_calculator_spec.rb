# frozen_string_literal: true

require_relative '../lib/delivery_calculator'

RSpec.describe DeliveryCalculator do
  describe '#calculate' do
    let(:calculator) { DeliveryCalculator.new(10 => 5.00, 20 => 3.00, 30 => 0) }

    it 'applies the correct delivery charge based on thresholds' do
      expect(calculator.calculate(5)).to eq(5.00)
      expect(calculator.calculate(10)).to eq(5.00)
      expect(calculator.calculate(15)).to eq(5.00)
      expect(calculator.calculate(20)).to eq(3.00)
      expect(calculator.calculate(25)).to eq(3.00)
      expect(calculator.calculate(30)).to eq(0)
      expect(calculator.calculate(100)).to eq(0)
    end
  end

  describe '.default' do
    let(:calculator) { DeliveryCalculator.default }

    it 'applies the default delivery charges' do
      expect(calculator.calculate(40)).to eq(4.95)
      expect(calculator.calculate(50)).to eq(2.95)
      expect(calculator.calculate(80)).to eq(2.95)
      expect(calculator.calculate(90)).to eq(0)
      expect(calculator.calculate(100)).to eq(0)
    end
  end
end
