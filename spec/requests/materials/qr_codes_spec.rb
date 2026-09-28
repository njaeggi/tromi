# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Materials::QrCodes", type: :request do
  let(:user) { create(:user) }
  let(:fabric) { create(:fabric, sku: "FABRIC-123") }

  context "unauthorized" do
    it "redirects to sign in" do
      get material_qr_code_path(fabric)

      expect(response).to redirect_to(new_session_path)
    end
  end

  context "authorized" do
    before do
      sign_in_as(user)
    end

    describe "GET#show" do
      it "downloads svg qr code" do
        get material_qr_code_path(fabric)

        expect(response).to have_http_status(:success)
        expect(response.media_type).to eq "image/svg+xml"
        expect(response.headers["Content-Disposition"]).to include("attachment")
        expect(response.headers["Content-Disposition"]).to include("FABRIC-123-qr.svg")
        expect(response.body).to include("<svg")
      end
    end
  end
end
