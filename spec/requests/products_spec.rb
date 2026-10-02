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

  describe "GET#new" do
    it "renders form" do
      get new_product_path

      expect(response).to have_http_status(:success)
      expect(response.body).to include("action=\"/products\"")
      expect(response.body).to include("method=\"post\"")
    end
  end

  describe "POST#create" do
    let(:fabric) { create(:fabric) }

    it "creates product" do
      expect do
        post products_path, params: {
          product: {
            name: "Denim Vest",
            sku: "PRODUCT-99",
            bill_of_materials_attributes: {
              "0" => { material_id: fabric.id, quantity: 1.5 }
            }
          }
        }
      end.to change(Product, :count).by(1).and change(BillOfMaterial, :count).by(1)

      expect(response).to redirect_to(product_path(Product.last))
    end

    it "ignores blank bill of material rows" do
      expect do
        post products_path, params: {
          product: {
            name: "Denim Vest",
            sku: "PRODUCT-99",
            bill_of_materials_attributes: {
              "0" => { material_id: "", quantity: "" }
            }
          }
        }
      end.to change(Product, :count).by(1).and not_change(BillOfMaterial, :count)
    end

    it "renders form again when invalid" do
      expect do
        post products_path, params: {
          product: {
            name: "",
            sku: ""
          }
        }
      end.not_to change(Product, :count)

      expect(response).to have_http_status(:unprocessable_content)
      expect(response.body).to include("be blank")
    end

    it "returns bad request without product params" do
      post products_path

      expect(response).to have_http_status(:bad_request)
    end
  end
end
