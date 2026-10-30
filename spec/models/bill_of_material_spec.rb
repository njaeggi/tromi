# frozen_string_literal: true

require "rails_helper"

RSpec.describe BillOfMaterial, type: :model do
  let(:bill_of_material) { build(:bill_of_material) }

  describe "validations" do
    it "is valid" do
      expect(bill_of_material).to be_valid
    end

    it "is invalid without quantity" do
      bill_of_material.quantity = nil

      expect(bill_of_material).to be_invalid
      expect(bill_of_material.errors.full_messages).to eq ["Quantity is not a number"]
    end

    it "is invalid with zero quantity" do
      bill_of_material.quantity = 0

      expect(bill_of_material).to be_invalid
      expect(bill_of_material.errors.full_messages).to eq ["Quantity must be greater than 0"]
    end

    it "is invalid with negative quantity" do
      bill_of_material.quantity = -4

      expect(bill_of_material).to be_invalid
      expect(bill_of_material.errors.full_messages).to eq ["Quantity must be greater than 0"]
    end

    it "is invalid without position" do
      bill_of_material.position = nil

      expect(bill_of_material).to be_invalid
      expect(bill_of_material.errors.full_messages).to eq ["Position is not a number"]
    end

    it "is invalid with negative position" do
      bill_of_material.position = -1

      expect(bill_of_material).to be_invalid
      expect(bill_of_material.errors.full_messages).to eq ["Position must be greater than or equal to 0"]
    end

    it "is invalid with duplicate material for same product" do
      existing = create(:bill_of_material)
      bill_of_material = build(:bill_of_material, product: existing.product, material: existing.material)

      expect(bill_of_material).to be_invalid
      expect(bill_of_material.errors.full_messages).to eq ["Material has already been taken"]
    end

    it "is invalid with too long care label name" do
      bill_of_material.care_label_name = "superlongnamewaytoolongactuallyidkwhattowriteanymorepleaseletthisbeenough"

      expect(bill_of_material).to be_invalid
      expect(bill_of_material.errors.full_messages).to eq [
        "Name on care label is too long (maximum is 26 characters)"
      ]
    end
  end

  describe "#name_on_care_label" do
    it "returns care label name" do
      bill_of_material.care_label_name = "Lining"

      expect(bill_of_material.name_on_care_label).to eq "Lining"
    end

    it "falls back to material name" do
      expect(bill_of_material.name_on_care_label).to eq "Black Washed Denim"
    end
  end

  describe "#cost" do
    it "multiplies quantity with material unit cost" do
      bill_of_material = build(:bill_of_material, material: build(:fabric), quantity: 2.5)

      expect(bill_of_material.cost).to eq 26.25
    end
  end
end
