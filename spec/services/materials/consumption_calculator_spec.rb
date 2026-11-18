# frozen_string_literal: true

require "rails_helper"

RSpec.describe Materials::ConsumptionCalculator do
  let(:consumption_calculator) { described_class.new }

  before do
    create(:material_quantity_log, created_at: Time.zone.local(2025, 12, 31, 23, 30))
    create(:material_quantity_log, created_at: Time.zone.local(2026, 1, 1, 0, 30))
    create(:material_quantity_log, created_at: Time.zone.local(2026, 1, 20))
    create(:material_quantity_log, created_at: Time.zone.local(2026, 3, 31, 23, 30))
    create(:material_quantity_log, created_at: Time.zone.local(2026, 4, 1))
  end

  describe "#monthly_totals" do
    it "returns each month" do
      expect(consumption_calculator.monthly_totals(Date.new(2026, 1)..Date.new(2026, 3, 31)).count).to eq 3
    end

    it "returns empty data objects for months without consumption" do
      expect(consumption_calculator.monthly_totals(Date.new(1991, 1)..Date.new(1992, 6, 30)).count).to eq 18
    end
  end

  describe "#monthly_total" do
    it "sums total costs of month" do
      expect(consumption_calculator.monthly_total(Date.new(2026, 1, 15))).to eq(42)
    end

    it "returns zero for month without consumption" do
      expect(consumption_calculator.monthly_total(Date.new(2026, 2))).to eq(0)
    end
  end
end
