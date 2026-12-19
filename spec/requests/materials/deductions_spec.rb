# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Materials::Deductions", type: :request do
  let(:user) { create(:user) }
  let(:fabric) { create(:fabric) }

  context "unauthorized" do
    it "redirects to sign in" do
      get new_material_deduction_path(fabric)

      expect(response).to redirect_to(new_session_path)
    end
  end

  context "authorized" do
    before do
      sign_in_as(user)
    end

    describe "GET#show" do
      it "renders deduction without navigation" do
        quantity_log = create(:material_quantity_log, material: fabric)

        get material_deduction_path(fabric, quantity_log)

        expect(response).to have_http_status(:success)
        expect(response.body).to include("Deducted 2 m")
        expect(response.body).not_to include("Dashboard")
      end

      it "does not find deduction of other material" do
        quantity_log = create(:material_quantity_log)

        get material_deduction_path(fabric, quantity_log)

        expect(response).to have_http_status(:not_found)
      end
    end

    describe "GET#new" do
      it "renders form without navigation" do
        get new_material_deduction_path(fabric)

        expect(response).to have_http_status(:success)
        expect(response.body).to include(fabric.name)
        expect(response.body).to include("name=\"material_quantity_log[quantity]\"")
        expect(response.body).not_to include("Dashboard")
      end
    end

    describe "POST#create" do
      it "logs deduction and decreases quantity" do
        expect do
          post material_deductions_path(fabric), params: { material_quantity_log: { quantity: "2.5" } }
        end.to change(Material::QuantityLog, :count).by(1)
                                                    .and change { fabric.reload.quantity }.by(-2.5)

        last_log = Material::QuantityLog.last

        expect(last_log.user).to eq user
        expect(last_log.material).to eq fabric
        expect(response).to redirect_to(material_deduction_path(fabric, last_log))

        follow_redirect!

        expect(response.body).to include("Deducted 2.5 m")
      end

      it "renders form again with unprocessable content if invalid" do
        expect do
          post material_deductions_path(fabric), params: { material_quantity_log: { quantity: "11" } }
        end.not_to change(Material::QuantityLog, :count)

        expect(response).to have_http_status(:unprocessable_content)
        expect(flash[:alert]).to eq("Quantity can't exceed the current stock level")
      end
    end
  end
end
