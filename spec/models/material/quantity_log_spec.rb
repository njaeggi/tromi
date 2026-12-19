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

  describe "#calculate_total_cost" do
    it "calculates from material unit cost on create" do
      material_quantity_log.validate

      expect(material_quantity_log.total_cost).to eq 21
    end
  end

  describe "#calculate_stock_after" do
    it "calculates from material quantity on create" do
      material_quantity_log.validate

      expect(material_quantity_log.stock_after).to eq 8
      expect(material_quantity_log.stock_before).to eq 10
    end
  end

  describe "#in_period" do
    let!(:too_early) { create(:material_quantity_log, created_at: 15.days.ago) }
    let!(:material_quantity_log1) { create(:material_quantity_log, created_at: 3.days.ago) }
    let!(:material_quantity_log2) { create(:material_quantity_log, created_at: 1.day.from_now) }
    let!(:too_late) { create(:material_quantity_log, created_at: 7.days.from_now) }

    it "returns logs within dates including full boundary days" do
      expect(
        Material::QuantityLog.in_period(5.days.ago..5.days.from_now)
      ).to contain_exactly(material_quantity_log1, material_quantity_log2)
    end
  end
end
