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

    it "is invalid without line" do
      product.line = nil

      expect(product).to be_invalid
      expect(product.errors.full_messages).to eq ["Line can't be blank"]
    end

    it "is invalid without collection" do
      product.collection = nil

      expect(product).to be_invalid
      expect(product.errors.full_messages).to eq ["Collection must exist"]
    end

    it "is invalid with duplicate sku" do
      create(:product, sku: "PRODUCT-99")
      product.sku = "PRODUCT-99"

      expect(product).to be_invalid
      expect(product.errors.full_messages).to eq ["SKU has already been taken"]
    end

    it "is invalid without a sku number if pattern is defined" do
      Setting.instance.update!(product_sku_pattern: "PRODUCT_{sku_number}")
      product.sku_number = nil

      expect(product).to be_invalid
      expect(product.errors.full_messages).to eq ["SKU number can't be blank"]
    end

    it "is invalid with a negative sku number" do
      product.sku_number = -1

      expect(product).to be_invalid
      expect(product.errors.full_messages).to eq ["SKU number must be greater than 0"]
    end

    it "is invalid with duplicate sku number" do
      create(:product, sku_number: 5)
      product.sku_number = 5

      expect(product).to be_invalid
      expect(product.errors.full_messages).to eq ["SKU number has already been taken"]
    end

    it "is invalid without manufacturing country" do
      product.manufacturing_country = nil

      expect(product).to be_invalid
      expect(product.errors.full_messages).to eq ["Manufacturing country can't be blank"]
    end

    it "is invalid with unknown manufacturing country" do
      product.manufacturing_country = "thisdoesntexist"

      expect(product).to be_invalid
      expect(product.errors.full_messages).to eq ["Manufacturing country is not included in the list"]
    end

    it "is invalid with duplicate material" do
      material = build(:fabric)
      product.bill_of_materials.build(material:, quantity: 1)
      product.bill_of_materials.build(material:, quantity: 2)

      expect(product).to be_invalid
      expect(product.errors.full_messages).to eq ["Bill of materials can't contain the same material twice"]
    end
  end

  describe "readonly" do
    before do
      product.save!
    end

    it "unit_cost is readonly" do
      expect { product.sku_number = 1 }.to raise_error(ActiveRecord::ReadonlyAttributeError)
    end

    it "collection is readonly" do
      expect { product.collection = create(:collection) }.to raise_error(ActiveRecord::ReadonlyAttributeError)
    end
  end

  describe "normalization" do
    it "normalizes blank manufacturing_country to nil" do
      product.manufacturing_country = ""

      expect(product.manufacturing_country).to be_nil
    end
  end

  describe "#generate_sku" do
    context "with sku pattern" do
      before { create(:setting, product_sku_pattern: "PRODUCT-{sku_number}") }

      it "generates sku on create and keeps it on update" do
        product.sku_number = 420
        product.save!

        expect(product.sku).to eq "PRODUCT-420"

        Setting.instance.update!(product_sku_pattern: "SOMENEWPATTERN-{sku_number}")
        product.update!(name: "Foo")

        expect(product.reload.sku).to eq "PRODUCT-420"
      end
    end

    it "keeps manual sku without sku pattern" do
      product.save!

      expect(product.sku).to eq "PRODUCT-12"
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
        build(:bill_of_material, material: build(:button), quantity: 8)
      ]

      expect(product.material_cost).to eq 28.65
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
