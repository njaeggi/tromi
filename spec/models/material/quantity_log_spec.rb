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
end
