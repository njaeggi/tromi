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

      it "renders current month by default" do
        create(:material_quantity_log)
        create(:material_quantity_log, created_at: 1.month.ago)

        get root_path

        expect(response.body).to include("CHF 21.00")
      end

      it "renders selected month" do
        create(:material_quantity_log, created_at: Time.zone.local(2026, 3, 15))
        create(:material_quantity_log, created_at: Time.zone.local(2026, 3, 20))

        get root_path(year: 2026, month: 3)

        expect(response.body).to include("CHF 42.00")
      end

      it "renders only month overview for frame request" do
        create(:material_quantity_log, created_at: Time.zone.local(2026, 3, 15))

        get root_path(year: 2026, month: 3), headers: { "Turbo-Frame" => "month_overview" }

        expect(response.body).to include("CHF 21.00")
        expect(response.body).not_to include("Consumption per month")
      end

      it "falls back to current month for invalid params" do
        create(:material_quantity_log)

        get root_path(year: "abc", month: 13)

        expect(response).to have_http_status(:success)
        expect(response.body).to include("CHF 21.00")
      end
    end
  end
end
