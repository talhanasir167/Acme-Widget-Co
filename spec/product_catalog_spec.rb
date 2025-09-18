# frozen_string_literal: true

require_relative '../lib/product_catalog'

RSpec.describe ProductCatalog do
  describe '#price' do
    let(:catalog) { ProductCatalog.new('A01' => 10.00, 'B02' => 20.00) }

    it 'returns the price for a valid product code' do
      expect(catalog.price('A01')).to eq(10.00)
      expect(catalog.price('B02')).to eq(20.00)
    end

    it 'raises an error for an invalid product code' do
      expect { catalog.price('C03') }.to raise_error(ArgumentError)
    end
  end

  describe '.default' do
    it 'creates a catalog with the default products' do
      catalog = ProductCatalog.default
      expect(catalog.price('R01')).to eq(32.95)
      expect(catalog.price('G01')).to eq(24.95)
      expect(catalog.price('B01')).to eq(7.95)
    end
  end
end
