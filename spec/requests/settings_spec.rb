# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Settings", type: :request do
  let(:user) { create(:user) }

  before do
    sign_in_as(user)
  end

  describe "GET#edit" do
    it "renders form" do
      get edit_settings_path

      expect(response).to have_http_status(:success)
      expect(response.body).to include("action=\"/settings\"")
    end
  end

  describe "PATCH#update" do
    it "updates setting" do
      patch settings_path, params: {
        setting: {
          brand_name: "Tromi",
          brand_code: "TRM",
          brand_legal_name: "Tromi",
          brand_email: "info@tromi.ch",
          product_sku_pattern: "PRODUCT-{sku_number}",
          brand_logo: fixture_upload("logo.png", "image/png")
        }
      }

      expect(Setting.instance).to have_attributes(
        brand_name: "Tromi",
        brand_code: "TRM",
        brand_legal_name: "Tromi",
        brand_email: "info@tromi.ch",
        product_sku_pattern: "PRODUCT-{sku_number}"
      )
      expect(Setting.instance.brand_logo.filename.to_s).to eq "logo.png"

      expect(response).to redirect_to(edit_settings_path)
      follow_redirect!
      expect(response.body).to include("Settings have been saved.")
    end

    it "rerenders form with invalid setting" do
      patch settings_path, params: { setting: { product_sku_pattern: "PRODUCT-{doesntexist}" } }

      expect(response).to have_http_status(:unprocessable_content)
      expect(response.body).to include("contains invalid placeholders: {doesntexist}")
    end
  end
end
