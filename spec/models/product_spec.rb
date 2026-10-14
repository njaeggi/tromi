# frozen_string_literal: true

require "rails_helper"

RSpec.describe Product, type: :model do
  let(:product) { build(:product, sku: "PRODUCT-12") }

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

    it "is invalid with duplicate material" do
      material = build(:fabric)
      product.bill_of_materials.build(material:, quantity: 1)
      product.bill_of_materials.build(material:, quantity: 2)

      expect(product).to be_invalid
      expect(product.errors.full_messages).to eq ["Bill of materials can't contain the same material twice"]
    end
  end

  describe "#bill_of_materials" do
    it "orders by position" do
      bill_of_material2 = create(:bill_of_material, product: product, position: 1)
      bill_of_material1 = create(:bill_of_material, product: product, position: 0)

      expect(product.bill_of_materials).to eq [bill_of_material1, bill_of_material2]
    end
  end

  describe "#bill_of_materials_attributes=" do
    let(:material) { create(:fabric) }

    it "builds bill of materials" do
      product.bill_of_materials_attributes = [{ material_id: material.id, quantity: 2.5 }]

      expect(product.bill_of_materials.map(&:material)).to eq [material]
    end

    it "ignores blank rows" do
      product.bill_of_materials_attributes = [{ material_id: "", quantity: 4, position: 1 }]

      expect(product.bill_of_materials).to be_empty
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

  describe "#to_s" do
    it "returns name with sku" do
      expect(product.to_s).to eq "Denim Jacket (PRODUCT-12)"
    end
  end

  describe "#destroy" do
    it "destroys bill of materials" do
      create(:bill_of_material, product: product)

      expect { product.destroy }.to change(BillOfMaterial, :count).by(-1)
    end
  end
end
