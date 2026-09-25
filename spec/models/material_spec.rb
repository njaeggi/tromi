# frozen_string_literal: true

require "rails_helper"

RSpec.describe Material, type: :model do
  let(:material) { create(:trim) }

  describe "validations" do
    it "is valid" do
      expect(material).to be_valid
    end

    it "is invalid without name" do
      material.name = nil

      expect(material).to be_invalid
      expect(material.errors.full_messages).to eq ["Name can't be blank"]
    end

    it "is invalid without type" do
      material.type = nil

      expect(material).to be_invalid
      expect(material.errors.full_messages).to eq ["Type can't be blank"]
    end

    it "is invalid without sku" do
      material.sku = nil

      expect(material).to be_invalid
      expect(material.errors.full_messages).to eq ["SKU can't be blank"]
    end

    it "is invalid with duplicate sku" do
      material2 = build(:trim, sku: material.sku)

      expect(material2).to be_invalid
      expect(material2.errors.full_messages).to eq ["SKU has already been taken"]
    end

    it "is invalid without quantity" do
      material.quantity = nil

      expect(material).to be_invalid
      expect(material.errors.full_messages).to eq ["Quantity is not a number"]
    end

    it "is invalid with negative quantity" do
      material.quantity = -1

      expect(material).to be_invalid
      expect(material.errors.full_messages).to eq ["Quantity must be greater than or equal to 0"]
    end

    it "is invalid without unit_cost" do
      material.unit_cost = nil

      expect(material).to be_invalid
      expect(material.errors.full_messages).to eq ["Unit cost is not a number"]
    end

    it "is invalid with negative unit_cost" do
      material.unit_cost = -1

      expect(material).to be_invalid
      expect(material.errors.full_messages).to eq ["Unit cost must be greater than or equal to 0"]
    end
  end
end
