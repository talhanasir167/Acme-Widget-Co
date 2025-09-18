# frozen_string_literal: true

class OfferRule
  def apply(items, catalog)
    raise NotImplementedError, "#{self.class} must implement #apply"
  end
end
