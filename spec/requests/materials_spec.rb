# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Materials", type: :request do
  let(:user) { create(:user) }
  let(:fabric) { create(:fabric) }
  let(:trim) { create(:trim) }

  before do
    sign_in_as(user)
    fabric
    trim
  end

  describe "GET#index" do
    it "renders table ordered by name" do
      get materials_path

      expect(response).to have_http_status(:success)
      expect(response.body).to match(/Black Washed Denim.*Brass Zipper/m)
    end

    it "renders materials in requested order" do
      get materials_path(order: "quantity", order_direction: "desc")

      expect(response.body).to match(/Brass Zipper.*Black Washed Denim/m)
    end

    it "renders only table for table frame request" do
      get materials_path, headers: { "Turbo-Frame" => "table_frame" }

      expect(response.body).to start_with("<turbo-frame id=\"table_frame\"")
      expect(response.body).to include("Black Washed Denim")
      expect(response.body).not_to include("<h1")
    end

    it "renders materials filtered by type" do
      get materials_path(type: "Material::Trim")

      expect(response.body).to include("Brass Zipper")
      expect(response.body).not_to include("Black Washed Denim")
      expect(response.body).to include("aria-current=\"true\">Trim</a>")
    end
  end

  describe "GET#show" do
    it "renders material" do
      get material_path(fabric)

      expect(response).to have_http_status(:success)
      expect(response.body).to include("Black Washed Denim (#{fabric.sku})")
    end

    it "returns not found for unknown material" do
      get material_path(id: 0)

      expect(response).to have_http_status(:not_found)
    end
  end

  describe "GET#new" do
    it "renders form for given type" do
      get new_material_path(type: Material::Ribbon.sti_name)

      expect(response).to have_http_status(:success)
      expect(response.body).to include("name=\"material[type]\"")
      expect(response.body).to include("value=\"#{Material::Ribbon.sti_name}\"")
    end
  end

  describe "POST#create" do
    it "creates material" do
      expect do
        post materials_path, params: {
          material: {
            name: "Raw Denim",
            sku: "FABRIC-99",
            quantity: 20,
            unit_cost: 12.5,
            composition: "100% Cotton",
            animal_origin: "1",
            weight: 400,
            width: 140,
            manufacturer: "Pitti Raboni SRL",
            supplier: "Sylkre SRL",
            supplier_sku: "SYL-8F3N5",
            country_of_origin: "IT",
            moq: 100,
            type: "Material::Fabric"
          }
        }
      end.to change(Material::Fabric, :count).by(1)

      expect(Material.last).to have_attributes(
        name: "Raw Denim",
        sku: "FABRIC-99",
        quantity: 20,
        unit_cost: 12.5,
        composition: "100% Cotton",
        animal_origin: true,
        weight: 400,
        width: 140,
        manufacturer: "Pitti Raboni SRL",
        supplier: "Sylkre SRL",
        supplier_sku: "SYL-8F3N5",
        country_of_origin: "IT",
        moq: 100
      )

      expect(response).to redirect_to(material_path(Material.last))
      follow_redirect!
      expect(response.body).to include("Raw Denim (FABRIC-99) has been created.")
    end

    it "renders form again when invalid" do
      expect do
        post materials_path, params: {
          material: { name: "", sku: "", unit_cost: 1, type: "Material::Fabric" }
        }
      end.not_to change(Material::Trim, :count)

      expect(response).to have_http_status(:unprocessable_content)
      expect(response.body).to include("New material")
    end
  end

  describe "GET#edit" do
    it "renders form with prefilled fields" do
      get edit_material_path(fabric)

      expect(response).to have_http_status(:success)
      expect(response.body).to include(fabric.sku)
    end
  end

  describe "PATCH#update" do
    it "updates material" do
      patch material_path(fabric), params: {
        material: {
          name: "Updated Denim",
          sku: "FABRIC-99",
          quantity: 20,
          composition: "100% Cotton",
          animal_origin: "1",
          weight: 400,
          width: 140,
          manufacturer: "Pitti Raboni SRL",
          supplier: "Sylkre SRL",
          supplier_sku: "SYL-2D6H1",
          country_of_origin: "IT",
          moq: 100
        }
      }

      expect(fabric.reload).to have_attributes(
        name: "Updated Denim",
        sku: "FABRIC-99",
        quantity: 20,
        composition: "100% Cotton",
        animal_origin: true,
        weight: 400,
        width: 140,
        manufacturer: "Pitti Raboni SRL",
        supplier: "Sylkre SRL",
        supplier_sku: "SYL-2D6H1",
        country_of_origin: "IT",
        moq: 100
      )

      expect(response).to redirect_to(material_path(fabric))
      follow_redirect!
      expect(response.body).to include("Updated Denim (FABRIC-99) has been updated.")
    end

    it "ignores unit_cost" do
      expect do
        patch material_path(fabric), params: { material: { name: "Updated Denim", unit_cost: 99 } }
      end.not_to(change { fabric.reload.unit_cost })
    end

    it "renders form again when invalid" do
      patch material_path(fabric), params: { material: { name: "" } }

      expect(response).to have_http_status(:unprocessable_content)
      expect(response.body).to include("Edit material")
    end

    it "returns bad request without material params" do
      patch material_path(fabric)

      expect(response).to have_http_status(:bad_request)
    end
  end

  describe "DELETE#destroy" do
    it "deletes material" do
      expect do
        delete material_path(trim)
      end.to change(Material, :count).by(-1)
      expect(response).to redirect_to(materials_path)
      expect(response).to have_http_status(:see_other)

      follow_redirect!

      expect(response.body).to include("Brass Zipper (#{trim.sku}) has been deleted.")
    end

    it "does show alert message if destroy fails" do
      Material.before_destroy do
        errors.add(:base, "Cannot be deleted because I want to")
        throw(:abort)
      end

      delete material_path(fabric)

      expect(response).to redirect_to(materials_path)
      expect(response).to have_http_status(:see_other)

      follow_redirect!

      expect(response.body).to include("Cannot be deleted because I want to")
    end
  end
end
