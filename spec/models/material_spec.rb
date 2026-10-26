# frozen_string_literal: true

require "rails_helper"

RSpec.describe Material, type: :model do
  let(:user) { create(:user) }
  let(:material) { create(:trim, sku: "TRIM-15") }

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
      material = build(:trim, unit_cost: nil)

      expect(material).to be_invalid
      expect(material.errors.full_messages).to eq ["Unit cost is not a number"]
    end

    it "is invalid with negative unit_cost" do
      material = build(:trim, unit_cost: -1)

      expect(material).to be_invalid
      expect(material.errors.full_messages).to eq ["Unit cost must be greater than or equal to 0"]
    end

    it "is invalid with unknown country of origin" do
      material.country_of_origin = "thisdoesntexist"

      expect(material).to be_invalid
      expect(material.errors.full_messages).to eq ["Country of origin is not included in the list"]
    end

    it "is invalid with zero moq" do
      material.moq = 0

      expect(material).to be_invalid
      expect(material.errors.full_messages).to eq ["Minimum order quantity must be greater than 0"]
    end

    it "is invalid with unspecified specification attributes present" do
      material.assign_attributes(width: 10, weight: 10, size: 10)

      expect(material).to be_invalid
      expect(material.errors.full_messages).to eq ["Width must be blank", "Weight must be blank", "Size must be blank"]
    end
  end

  describe "normalization" do
    it "normalizes blank country_of_origin to nil" do
      material.country_of_origin = ""

      expect(material.country_of_origin).to be_nil
    end
  end

  describe "readonly" do
    it "unit_cost is readonly" do
      expect { material.unit_cost = 1 }.to raise_error(ActiveRecord::ReadonlyAttributeError)
    end
  end

  describe ".total_stock_value" do
    it "sums total value of all materials" do
      create(:fabric, quantity: 10, unit_cost: 10.5)
      create(:trim, quantity: 2310, unit_cost: 0.3)

      expect(described_class.total_stock_value).to eq 798
    end

    it "respects scopes" do
      create(:fabric, quantity: 10, unit_cost: 10.5)
      create(:trim, quantity: 2310, unit_cost: 0.3)

      expect(Material::Fabric.total_stock_value).to eq 105
    end

    it "returns zero without materials" do
      expect(Material.none.total_stock_value).to eq 0
    end
  end

  describe "#stock_value" do
    it "multiplies quantity with unit cost" do
      expect(material.stock_value).to eq 693
    end
  end

  describe "#destroy" do
    it "is prevented when used by product" do
      create(:bill_of_material, material:)

      expect(material.destroy).to be false
    end

    it "is prevented when quantity logs exist" do
      create(:material_quantity_log, material:)

      expect(material.destroy).to be false
      expect(material.errors.full_messages).to eq [
        "Cannot be deleted because it is still referenced by material quantity logs."
      ]
    end
  end

  describe "#deduct" do
    let(:last_log) { Material::QuantityLog.last }

    it "logs the deduction and decreases quantity" do
      expect do
        material.deduct("10.5", user:)
      end.to change { material.reload.quantity }.by(-10.5)

      expect(last_log).to be_persisted
      expect(last_log).to have_attributes(quantity: 10.5, total_cost: 3.15, user:)
    end

    it "does not change quantity when invalid" do
      expect { material.deduct(5000, user:) }
        .to not_change(Material::QuantityLog, :count)
        .and(not_change { material.reload.quantity })
    end
  end

  describe ".specifications" do
    it "returns specification units" do
      expect(Material::Fabric.specifications).to eq(width: :centimeter, weight: :gsm)
    end

    it "defaults to no specifications" do
      expect(Material::Trim.specifications).to eq({})
    end
  end

  describe "#to_s" do
    it "returns name with sku" do
      expect(material.to_s).to eq "Brass Zipper (TRIM-15)"
    end
  end
end
