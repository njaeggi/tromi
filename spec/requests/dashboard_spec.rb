# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Dashboard", type: :request do
  describe "GET#show" do
    context "unauthorized" do
      it "redirects to sign in" do
        get root_path

        expect(response).to redirect_to(new_session_path)
      end
    end

    context "authorized" do
      before do
        sign_in_as(create(:user))
      end

      it "renders dashboard" do
        create(:material_quantity_log)

        get root_path

        expect(response).to have_http_status(:success)
        expect(response.body).to include("Dashboard")
      end
    end
  end
end
