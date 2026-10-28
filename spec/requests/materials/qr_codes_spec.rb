# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Materials::QrCodes", type: :request do
  let(:user) { create(:user) }
  let(:fabric) { create(:fabric, sku: "FABRIC-123") }
  let(:ribbon) { create(:ribbon, sku: "RIBBON-456") }

  def pdf = response.body

  context "unauthorized" do
    describe "GET#index" do
      it "redirects to sign" do
        get qr_codes_materials_path

        expect(response).to redirect_to(new_session_path)
      end
    end

    describe "GET#show" do
      it "redirects to sign in" do
        get material_qr_code_path(fabric)

        expect(response).to redirect_to(new_session_path)
      end
    end
  end

  context "authorized" do
    before do
      sign_in_as(user)
    end

    describe "GET#index" do
      it "downloads pdf with labels for all materials" do
        fabric
        ribbon

        get qr_codes_materials_path

        expect(response).to have_http_status(:success)
        expect(response.media_type).to eq "application/pdf"
        expect(response.headers["Content-Disposition"]).to include("attachment", "material-qr-codes.pdf")
        expect(pdf_text).to include("FABRIC-123", "RIBBON-456")
      end
    end

    describe "GET#show" do
      it "downloads pdf with label for material" do
        ribbon

        get material_qr_code_path(fabric)

        expect(response).to have_http_status(:success)
        expect(response.media_type).to eq "application/pdf"
        expect(response.headers["Content-Disposition"]).to include("attachment", "FABRIC-123-qr.pdf")
        expect(pdf_text).to include("FABRIC-123")
        expect(pdf_text).not_to include("RIBBON-456")
      end
    end
  end
end
