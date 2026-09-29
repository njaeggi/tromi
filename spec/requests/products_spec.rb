# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Products", type: :request do
  let(:user) { create(:user) }
  let(:bill_of_material) { create(:bill_of_material) }

  before do
    sign_in_as(user)
  end

  describe "GET#index" do
    it "renders table" do
      bill_of_material

      get products_path

      expect(response).to have_http_status(:success)
      expect(response.body).to include("Denim Jacket")
    end
  end

  describe "GET#show" do
    it "renders product" do
      get product_path(bill_of_material.product)

      expect(response).to have_http_status(:success)
      expect(response.body).to include("Denim Jacket")
    end

    it "returns not found for unknown product" do
      get product_path(id: 0)

      expect(response).to have_http_status(:not_found)
    end
  end
end
