# frozen_string_literal: true

require "rails_helper"

RSpec.describe Product, type: :model do
  let(:product) { build(:product) }

  describe "validations" do
    it "is valid" do
      expect(product).to be_valid
    end

    it "is invalid without name" do
      product.name = nil

      expect(product).to be_invalid
      expect(product.errors.full_messages).to eq ["Name can't be blank"]
    end

    it "is invalid without sku" do
      product.sku = nil

      expect(product).to be_invalid
      expect(product.errors.full_messages).to eq ["SKU can't be blank"]
    end

    it "is invalid with duplicate sku" do
      create(:product, sku: "PRODUCT-99")
      product.sku = "PRODUCT-99"

      expect(product).to be_invalid
      expect(product.errors.full_messages).to eq ["SKU has already been taken"]
    end
  end

  describe "#material_cost" do
    it "sums cost of all materials" do
      product.bill_of_materials = [
        build(:bill_of_material, material: build(:fabric), quantity: 2.5),
        build(:bill_of_material, material: build(:thread), quantity: 0.2)
      ]

      expect(product.material_cost).to eq 34.5
    end

    it "returns zero without materials" do
      expect(product.material_cost).to eq 0
    end
  end

  describe "#destroy" do
    it "destroys bill of materials" do
      create(:bill_of_material, product: product)

      expect { product.destroy }.to change(BillOfMaterial, :count).by(-1)
    end
  end
end
