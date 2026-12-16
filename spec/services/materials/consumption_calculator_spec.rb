# frozen_string_literal: true

require "rails_helper"

RSpec.describe Materials::ConsumptionCalculator do
  let(:calculator) { described_class.new }
  let(:fabric) { create(:fabric) }
  let(:button) { create(:button) }

  before do
    create(:material_quantity_log, material: fabric, created_at: Time.zone.local(2025, 12, 31, 23, 30))
    create(:material_quantity_log, material: fabric, created_at: Time.zone.local(2026, 1, 1, 0, 30))
    create(:material_quantity_log, material: fabric, created_at: Time.zone.local(2026, 1, 10))
    create(:material_quantity_log, material: button, created_at: Time.zone.local(2026, 1, 20))
    create(:material_quantity_log, material: fabric, created_at: Time.zone.local(2026, 3, 31, 23, 30))
    create(:material_quantity_log, material: fabric, created_at: Time.zone.local(2026, 4, 1))
  end

  describe "#totals_by_month" do
    it "sums cost per month" do
      expect(calculator.totals_by_month(Date.new(2026, 1)..Date.new(2026, 3, 31)).map(&:total)).to eq [42.6, 0, 21]
    end

    it "returns months across years" do
      expect(calculator.totals_by_month(Date.new(1991, 1)..Date.new(1992, 6, 30)).count).to eq 18
    end
  end

  describe "#totals_by_material" do
    it "sums quantity and cost per material ordered by cost" do
      expect(calculator.totals_by_material(Date.new(2026, 1))).to match [
        have_attributes(material: fabric, quantity: 4, total: 42),
        have_attributes(material: button, quantity: 2, total: 0.6)
      ]
    end

    it "returns empty list for month without consumption" do
      expect(calculator.totals_by_material(Date.new(2026, 2))).to be_empty
    end
  end
end
