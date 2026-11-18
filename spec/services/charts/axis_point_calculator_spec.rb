# frozen_string_literal: true

require "rails_helper"

RSpec.describe Charts::AxisPointCalculator do
  describe "#points" do
    it "rounds steps up to nice numbers" do
      expect(described_class.new(max: 3481.5).points).to eq [0, 2000, 4000, 6000]
      expect(described_class.new(max: 900).points).to eq [0, 500, 1000, 1500]
      expect(described_class.new(max: 120).points).to eq [0, 50, 100, 150]
    end

    it "keeps exact steps" do
      expect(described_class.new(max: 15_000).points).to eq [0, 5000, 10_000, 15_000]
    end

    it "returns default steps without values" do
      expect(described_class.new(max: 0).points).to eq [0, 1, 2, 3]
    end

    it "returns requested number of axis points" do
      expect(described_class.new(max: 100, axis_points_count: 5).points).to eq [0, 25, 50, 75, 100]
    end
  end
end
