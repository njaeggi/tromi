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
          label_name: "Tromi",
          label_code: "TRM",
          product_sku_pattern: "PRODUCT-{sku_number}"
        }
      }

      expect(response).to redirect_to(edit_settings_path)
      expect(Setting.instance).to have_attributes(
        label_name: "Tromi",
        label_code: "TRM",
        product_sku_pattern: "PRODUCT-{sku_number}"
      )

      follow_redirect!

      expect(response.body).to include("Settings have been saved.")
    end
  end
end
