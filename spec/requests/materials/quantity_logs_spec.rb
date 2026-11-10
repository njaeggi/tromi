# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Materials::QuantityLogs", type: :request do
  describe "GET#index" do
    context "unauthorized" do
      it "redirects to sign in" do
        get quantity_logs_path

        expect(response).to redirect_to(new_session_path)
      end
    end

    context "authorized" do
      before do
        sign_in_as(create(:user))
      end

      describe "GET#index" do
        it "renders quantity logs" do
          create(:material_quantity_log)

          get quantity_logs_path

          expect(response).to have_http_status(:success)
          expect(response.body).to include("Black Washed Denim")
        end

        it "renders quantity logs in requested order" do
          create(:material_quantity_log, material: create(:fabric, name: "Wool"), quantity: 3)
          create(:material_quantity_log, material: create(:fabric, name: "Cotton"), quantity: 1)

          get quantity_logs_path(order: "quantity", order_direction: "asc")

          expect(response.body).to match(/Cotton.*Wool/m)
        end

        it "renders only table for table frame request" do
          create(:material_quantity_log)

          get quantity_logs_path, headers: { "Turbo-Frame" => "table_frame" }

          expect(response.body).to start_with("<turbo-frame id=\"table_frame\"")
          expect(response.body).to include("Black Washed Denim")
          expect(response.body).not_to include("<h1")
        end
      end
    end
  end
end
