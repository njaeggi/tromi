# frozen_string_literal: true

require "rails_helper"

RSpec.describe Products::SkuGenerator do
  let!(:setting) { create(:setting, product_sku_pattern: "PRODUCT-{sku_number}") }
  let(:product) { build(:product, sku_number: 42) }

  describe "#placeholders_in" do
    it "returns placeholders" do
      expect(described_class.placeholders_in("PRODUCT-{sku_number}-{color}")).to eq [:sku_number, :color]
    end

    it "returns empty array without placeholders" do
      expect(described_class.placeholders_in("PRODUCT-001")).to eq []
    end
  end

  describe "#generate" do
    it "replaces placeholder" do
      expect(described_class.new(product:).generate).to eq "PRODUCT-42"
    end

    it "replaces repeated placeholder" do
      setting.update!(product_sku_pattern: "{sku_number}-{sku_number}")

      expect(described_class.new(product:).generate).to eq "42-42"
    end
  end

  describe "PLACEHOLDERS" do
    def resolve(placeholder) = described_class::PLACEHOLDERS.fetch(placeholder).call(product)

    it "resolves sku_number" do
      expect(resolve(:sku_number)).to eq 42
    end

    it "resolves main_material to sku of first material by position" do
      product.bill_of_materials.build(material: build(:fabric, sku: "FABRIC-2"), quantity: 1, position: 1)
      product.bill_of_materials.build(material: build(:fabric, sku: "FABRIC-1"), quantity: 1, position: 0)

      expect(resolve(:main_material)).to eq "FABRIC-1"
    end

    it "resolves brand_name" do
      expect(resolve(:brand_name)).to eq "Tromi"
    end

    it "resolves brand_code" do
      expect(resolve(:brand_code)).to eq "TRM"
    end

    it "resolves line" do
      expect(resolve(:line)).to eq "U"
    end

    it "resolves collection_code" do
      product.collection = build(:collection, code: "SS19")

      expect(resolve(:collection_code)).to eq "SS19"
    end
  end
end
