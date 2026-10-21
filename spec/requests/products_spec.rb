# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Products", type: :request do
  let(:user) { create(:user) }
  let(:fabric) { create(:fabric) }
  let(:trim) { create(:trim) }
  let!(:product) { create(:product) }
  let!(:bill_of_material) { create(:bill_of_material, material: fabric, product: product) }

  before do
    sign_in_as(user)
  end

  describe "GET#index" do
    it "renders table" do
      get products_path

      expect(response).to have_http_status(:success)
      expect(response.body).to include("Denim Jacket")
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
    it "creates product" do
      expect do
        post products_path, params: {
          product: {
            name: "Denim Vest",
            sku: "PRODUCT-99",
            sku_number: 99,
            line: "W",
            collection: "Spring 2027",
            country_of_origin: "CH",
            care_instructions: "Wash inside out\nDo not soak",
            washing: "hand_wash",
            bleaching: "do_not_bleach",
            tumble_drying: "do_not_tumble_dry",
            ironing: "low",
            professional_cleaning: "do_not_dry_clean",
            bill_of_materials_attributes: {
              "0" => {
                material_id: fabric.id,
                quantity: 1.5,
                position: 1
              }
            }
          }
        }
      end.to change(Product, :count).by(1).and change(BillOfMaterial, :count).by(1)

      expect(Product.last).to have_attributes(
        name: "Denim Vest",
        sku: "PRODUCT-99",
        sku_number: 99,
        line: "W",
        collection: "Spring 2027",
        country_of_origin: "CH",
        care_instructions: "Wash inside out\nDo not soak",
        washing: "hand_wash",
        bleaching: "do_not_bleach",
        tumble_drying: "do_not_tumble_dry",
        ironing: "low",
        professional_cleaning: "do_not_dry_clean"
      )
      expect(BillOfMaterial.last).to have_attributes(
        material_id: fabric.id,
        quantity: 1.5,
        position: 1
      )

      expect(response).to redirect_to(products_path)
      follow_redirect!
      expect(response.body).to include("Denim Vest (PRODUCT-99) has been created.")
    end

    it "ignores blank bill of material rows" do
      expect do
        post products_path, params: {
          product: {
            name: "Denim Vest",
            sku: "PRODUCT-99",
            line: "A",
            bill_of_materials_attributes: {
              "0" => { material_id: "" }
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

  describe "GET#edit" do
    it "renders form" do
      get edit_product_path(bill_of_material.product)

      expect(response).to have_http_status(:success)
      expect(response.body).to include("action=\"#{product_path(bill_of_material.product)}\"")
    end

    it "returns not found for unknown product" do
      get edit_product_path(id: 0)

      expect(response).to have_http_status(:not_found)
    end
  end

  describe "PATCH#update" do
    it "updates product" do
      patch product_path(product), params: {
        product: {
          name: "Denim Vest",
          sku: "PRODUCT-99",
          line: "K",
          collection: "Fall 2027",
          country_of_origin: "IT",
          care_instructions: "Do not soak",
          washing: "hand_wash",
          bleaching: "any_bleach",
          tumble_drying: "low_temperature",
          ironing: "low",
          professional_cleaning: "do_not_dry_clean",
          bill_of_materials_attributes: {
            "0" => {
              id: bill_of_material.id,
              material_id: trim.id,
              quantity: 4,
              position: 2
            }
          }
        }
      }

      expect(product.reload).to have_attributes(
        name: "Denim Vest",
        sku: "PRODUCT-99",
        line: "K",
        collection: "Fall 2027",
        country_of_origin: "IT",
        care_instructions: "Do not soak",
        washing: "hand_wash",
        bleaching: "any_bleach",
        tumble_drying: "low_temperature",
        ironing: "low",
        professional_cleaning: "do_not_dry_clean"
      )
      expect(bill_of_material.reload).to have_attributes(
        material_id: trim.id,
        quantity: 4,
        position: 2
      )

      expect(response).to redirect_to(products_path)
      follow_redirect!
      expect(response.body).to include("Denim Vest (PRODUCT-99) has been updated.")
    end

    it "removes bill of material" do
      expect do
        patch product_path(product), params: {
          product: {
            bill_of_materials_attributes: {
              "0" => { id: bill_of_material.id, _destroy: "1" }
            }
          }
        }
      end.to change(BillOfMaterial, :count).by(-1)
    end

    it "renders form again when invalid" do
      patch product_path(product), params: { product: { name: "" } }

      expect(response).to have_http_status(:unprocessable_content)
      expect(response.body).to include("be blank")
    end
  end

  describe "DELETE#destroy" do
    it "destroys product" do
      expect do
        delete product_path(product)
      end.to change(Product, :count).by(-1)
      expect(response).to redirect_to(products_path)
      expect(response).to have_http_status(:see_other)

      follow_redirect!

      expect(response.body).to include("Denim Jacket (#{product.sku}) has been deleted.")
    end

    it "does show alert message if destroy fails" do
      Product.before_destroy do
        errors.add(:base, "Cannot be deleted because I want to")
        throw(:abort)
      end

      delete product_path(product)

      expect(response).to redirect_to(products_path)
      expect(response).to have_http_status(:see_other)

      follow_redirect!

      expect(response.body).to include("Cannot be deleted because I want to")
    end
  end
end
