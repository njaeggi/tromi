# frozen_string_literal: true

require "rails_helper"

RSpec.describe Material::QuantityLog, type: :model do
  let(:material_quantity_log) { build(:material_quantity_log) }

  describe "validations" do
    it "is valid" do
      expect(material_quantity_log).to be_valid
    end

    it "is invalid without quantity" do
      material_quantity_log.quantity = nil

      expect(material_quantity_log).to be_invalid
      expect(material_quantity_log.errors.full_messages).to eq ["Quantity is not a number"]
    end

    it "is invalid with negative quantity" do
      material_quantity_log.quantity = -4

      expect(material_quantity_log).to be_invalid
      expect(material_quantity_log.errors.full_messages).to eq ["Quantity must be greater than 0"]
    end

    it "is invalid if not enough material in stock" do
      material_quantity_log.quantity = 130

      expect(material_quantity_log).to be_invalid
      expect(material_quantity_log.errors.full_messages).to eq ["Quantity can't exceed the current stock level"]
    end
  end

  describe "#in_period" do
    let!(:too_early) { create(:material_quantity_log, created_at: 15.days.ago) }
    let!(:material_quantity_log1) { create(:material_quantity_log, created_at: 3.days.ago) }
    let!(:material_quantity_log2) { create(:material_quantity_log, created_at: 1.day.from_now) }
    let!(:too_late) { create(:material_quantity_log, created_at: 7.days.from_now) }

    it "returns logs within the period including boundaries" do
      expect(
        Material::QuantityLog.in_period(5.days.ago, 5.days.from_now)
      ).to contain_exactly(material_quantity_log1, material_quantity_log2)
    end
  end

  describe "#total_cost" do
    it "sums quantity times material unit cost" do
      create(:material_quantity_log, material: create(:fabric, unit_cost: 10.5), quantity: 2)
      create(:material_quantity_log, material: create(:trim, unit_cost: 0.3), quantity: 100)

      expect(Material::QuantityLog.total_cost).to eq 51
    end

    it "respects scopes" do
      create(:material_quantity_log, material: create(:fabric, unit_cost: 10), quantity: 2)
      create(:material_quantity_log, material: create(:trim, unit_cost: 0.3), quantity: 100, created_at: 1.month.ago)

      expect(Material::QuantityLog.in_period(1.week.ago, 1.week.from_now).total_cost).to eq 20
    end

    it "returns zero without logs" do
      expect(Material::QuantityLog.none.total_cost).to eq 0
    end
  end
end
