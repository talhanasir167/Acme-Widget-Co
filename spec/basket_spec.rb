# frozen_string_literal: true

require_relative '../lib/basket'
require_relative '../lib/product_catalog'
require_relative '../lib/delivery_calculator'
require_relative '../lib/offers/buy_one_get_one_half_price'

RSpec.describe Basket do
  let(:catalog) { ProductCatalog.default }
  let(:delivery_calculator) { DeliveryCalculator.default }
  let(:red_widget_offer) { Offers::BuyOneGetOneHalfPrice.new('R01') }

  describe '#add' do
    let(:basket) { Basket.new(catalog, delivery_calculator) }

    it 'returns true and adds the item when product exists' do
      expect(basket.add('B01')).to eq(true)
      expect(basket.add('G01')).to eq(true)
      expect(basket.add('R01')).to eq(true)
    end

    it 'returns false and outputs an error when product does not exist' do
      expect { basket.add('Z99') }.to output(/Error: Unknown product code/).to_stdout
      expect(basket.add('Z99')).to eq(false)
    end
  end

  describe '#total' do
    context 'with no offers' do
      let(:basket) { Basket.new(catalog, delivery_calculator) }

      it 'calculates total correctly for a single item with delivery' do
        basket.add('B01')
        expect(basket.total).to eq(7.95 + 4.95)
      end

      it 'calculates total correctly for multiple items with delivery' do
        basket.add('B01')
        basket.add('G01')
        expect(basket.total).to eq(7.95 + 24.95 + 4.95)
      end

      it 'applies medium delivery charge threshold' do
        basket.add('G01')
        basket.add('G01')
        expect(basket.total).to eq(49.90 + 4.95)
      end

      it 'applies small delivery charge threshold' do
        basket.add('G01')
        basket.add('G01')
        basket.add('B01')
        expect(basket.total).to eq(60.8)
      end

      it 'applies free delivery threshold' do
        basket.add('R01')
        basket.add('R01')
        basket.add('G01')
        expect(basket.total).to eq(90.85)
      end
    end

    context 'with red widget offer' do
      let(:basket) { Basket.new(catalog, delivery_calculator, [red_widget_offer]) }

      it 'applies the offer discount correctly for a single pair' do
        basket.add('R01')
        basket.add('R01')
        expect(basket.total).to eq(49.43 + 4.95)
      end

      it 'applies the offer discount correctly for multiple pairs' do
        basket.add('R01')
        basket.add('R01')
        basket.add('R01')
        basket.add('R01')
        expect(basket.total).to eq(98.85)
      end
    end
  end

  context 'example baskets from requirements' do
    let(:basket) { Basket.new(catalog, delivery_calculator, [red_widget_offer]) }

    it 'calculates B01, G01 correctly' do
      basket.add('B01')
      basket.add('G01')
      expect(basket.total).to eq(37.85)
    end

    it 'calculates R01, R01 correctly' do
      basket.add('R01')
      basket.add('R01')
      expect(basket.total).to eq(54.38)
    end

    it 'calculates R01, G01 correctly' do
      basket.add('R01')
      basket.add('G01')
      expect(basket.total).to eq(60.85)
    end

    it 'calculates B01, B01, R01, R01, R01 correctly' do
      basket.add('B01')
      basket.add('B01')
      basket.add('R01')
      basket.add('R01')
      basket.add('R01')
      expect(basket.total).to eq(98.28)
    end
  end
end
