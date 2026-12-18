# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Materials::Deductions", type: :request do
  let(:user) { create(:user) }
  let(:fabric) { create(:fabric) }

  context "unauthorized" do
    it "redirects to sign in" do
      get material_deduct_path(fabric)

      expect(response).to redirect_to(new_session_path)
    end
  end

  context "authorized" do
    before do
      sign_in_as(user)
    end

    describe "GET#new" do
      it "renders form without navigation" do
        get material_deduct_path(fabric)

        expect(response).to have_http_status(:success)
        expect(response.body).to include(fabric.name)
        expect(response.body).to include("name=\"material_quantity_log[quantity]\"")
        expect(response.body).not_to include("Dashboard")
      end
    end

    describe "POST#create" do
      it "logs deduction and decreases quantity" do
        expect do
          post material_deduct_path(fabric), params: { material_quantity_log: { quantity: "2.5" } }
        end.to change(Material::QuantityLog, :count).by(1)
                                                    .and change { fabric.reload.quantity }.by(-2.5)

        last_log = Material::QuantityLog.last

        expect(last_log.user).to eq user
        expect(last_log.material).to eq fabric
        expect(response).to redirect_to(material_deduct_path(fabric))

        follow_redirect!

        expect(response.body).to include("Deducted 2.5 from stock.")
      end

      it "renders form again with unprocessable content if invalid" do
        expect do
          post material_deduct_path(fabric), params: { material_quantity_log: { quantity: "11" } }
        end.not_to change(Material::QuantityLog, :count)

        expect(response).to have_http_status(:unprocessable_content)
        expect(flash[:alert]).to eq("Quantity can't exceed the current stock level")
      end
    end
  end
end
