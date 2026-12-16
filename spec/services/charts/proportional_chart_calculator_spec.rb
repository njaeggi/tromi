# frozen_string_literal: true

require "rails_helper"

RSpec.describe Charts::ProportionalChartCalculator do
  let(:item) { Data.define(:total) }
  let(:items) { [50, 30, 10, 5, 5].map { item.new(it) } }

  describe "#slices" do
    it "places slices by share" do
      expect(described_class.new(items.first(3), value: :total, max_slices: 3).slices).to match [
        have_attributes(item: items[0], start: 0, share: 55.56),
        have_attributes(item: items[1], start: 55.56, share: 33.33),
        have_attributes(item: items[2], start: 88.89, share: 11.11)
      ]
    end

    it "merges items beyond max slices into other slice" do
      slices = described_class.new(items, value: :total, max_slices: 3).slices

      expect(slices.map(&:share)).to eq [50, 30, 20]
      expect(slices.last).to have_attributes(item: nil, other?: true)
    end

    it "returns no slices without items" do
      expect(described_class.new([], value: :total, max_slices: 3).slices).to be_empty
    end
  end

  describe "#sliced_items" do
    it "returns items without merged ones" do
      expect(described_class.new(items, value: :total, max_slices: 3).sliced_items).to eq items.first(2)
    end
  end

  describe Charts::ProportionalChartCalculator::Slice do
    describe "#middle_point" do
      it "starts at top going clockwise" do
        expect(described_class.new(item: nil, start: 0, share: 0).middle_point(center: 10, radius: 5)).to eq [10, 5]
        expect(described_class.new(item: nil, start: 0, share: 50).middle_point(center: 10, radius: 5)).to eq [15, 10]
        expect(described_class.new(item: nil, start: 25, share: 50).middle_point(center: 10, radius: 5)).to eq [10, 15]
      end
    end
  end
end
