# frozen_string_literal: true

require "rails_helper"

RSpec.describe Setting, type: :model do
  it "creates setting if none exists" do
    expect { described_class.instance }.to change(described_class, :count).by(1)
  end

  describe "setting exists" do
    let!(:setting) { create(:setting) }

    it "returns existing setting" do
      expect(described_class.instance).to eq setting
    end

    it "prevents second setting" do
      expect { create(:setting) }.to raise_error(ActiveRecord::RecordNotUnique)
    end

    describe "normalization" do
      it "converts blank strings to nil" do
        setting.update!(label_code: "")

        expect(setting.label_code).to be_nil
      end
    end
  end

  describe "validations" do
    let(:setting) { build(:setting) }

    it "is valid with known product_sku_pattern placeholder" do
      setting.product_sku_pattern = "PRODUCT-{sku_number}"

      expect(setting).to be_valid
    end

    it "is valid without product_sku_pattern placeholder" do
      setting.product_sku_pattern = "PRODUCT-001"

      expect(setting).to be_valid
    end

    it "is invalid with unknown product_sku_pattern placeholder" do
      setting.product_sku_pattern = "PRODUCT-{doesntexist}"

      expect(setting).to be_invalid
      expect(setting.errors.full_messages).to eq ["Product SKU pattern contains invalid placeholders: {doesntexist}"]
    end
  end
end
