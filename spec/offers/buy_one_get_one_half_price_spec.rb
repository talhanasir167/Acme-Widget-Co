# frozen_string_literal: true

require_relative '../../lib/offers/buy_one_get_one_half_price'
require_relative '../../lib/product_catalog'

RSpec.describe Offers::BuyOneGetOneHalfPrice do
  let(:catalog) { ProductCatalog.new('R01' => 32.95, 'B01' => 7.95) }
  let(:offer) { described_class.new('R01') }

  describe '#apply' do
    it 'returns no discount when there are no qualifying items' do
      expect(offer.apply([], catalog)).to eq(0)
      expect(offer.apply(['B01'], catalog)).to eq(0)
    end

    it 'returns no discount when there is only one qualifying item' do
      expect(offer.apply(['R01'], catalog)).to eq(0)
    end

    it 'returns half price discount for one pair' do
      expect(offer.apply( %w[R01 R01], catalog)).to eq(32.95 / 2)
    end

    it 'returns half price discount for one pair among other items' do
      expect(offer.apply(%w[B01 R01 R01 B01], catalog)).to eq(32.95 / 2)
    end

    it 'returns half price discount for multiple pairs' do
      expect(offer.apply(%w[R01 R01 R01 R01], catalog)).to eq(32.95)
    end

    it 'returns half price discount for even-numbered items only' do
      expect(offer.apply(%w[R01 R01 R01], catalog)).to eq(32.95 / 2)
    end
  end
end
