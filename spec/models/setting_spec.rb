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
        setting.update!(brand_code: "")

        expect(setting.brand_code).to be_nil
      end
    end
  end

  describe "validations" do
    let(:setting) { build(:setting) }

    it "is valid" do
      expect(setting).to be_valid
    end

    it "is invalid with non email brand_email" do
      setting.brand_email = "tromi.ch"

      expect(setting).to be_invalid
      expect(setting.errors.full_messages).to eq ["Contact email is invalid"]
    end

    it "is invalid with too long brand_legal_name" do
      setting.brand_legal_name = "superlongnamewowthisissoexcitingwhywouldyounameyourcompanylikethis"

      expect(setting).to be_invalid
      expect(setting.errors.full_messages).to eq ["Legal name is too long (maximum is 16 characters)"]
    end

    it "is invalid with too long brand_email" do
      setting.brand_email = "superlongnamewowthisissoexcitingwhywouldyounameyourcompanylikethis@example.com"

      expect(setting).to be_invalid
      expect(setting.errors.full_messages).to eq ["Contact email is too long (maximum is 16 characters)"]
    end

    it "is invalid with unknown product_sku_pattern placeholder" do
      setting.product_sku_pattern = "PRODUCT-{doesntexist}"

      expect(setting).to be_invalid
      expect(setting.errors.full_messages).to eq ["Product SKU pattern contains invalid placeholders: {doesntexist}"]
    end

    it "is invalid with non image brand_logo" do
      setting.brand_logo.attach(fixture_upload("text.txt", "text/plain"))

      expect(setting).to be_invalid
      expect(setting.errors.full_messages).to eq ["Brand logo must be one of PNG, JPG"]
    end

    it "is invalid with too large brand_logo" do
      allow(Rails.configuration.x.uploads).to receive(:image_max_size).and_return(100)
      setting.brand_logo.attach(fixture_upload("logo.png", "image/png"))

      expect(setting).to be_invalid
      expect(setting.errors.full_messages).to eq ["Brand logo must be at most 100 Bytes"]
    end
  end
end
