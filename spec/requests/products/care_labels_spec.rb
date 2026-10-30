# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Products::CareLabels", type: :request do
  let(:product) { create(:product, sku: "PRODUCT-123") }
  let(:collection) { product.collection }

  describe "GET#show" do
    context "unauthorized" do
      it "redirects to sign in" do
        get collection_product_care_label_path(collection, product)

        expect(response).to redirect_to(new_session_path)
      end
    end

    context "authorized" do
      before do
        sign_in_as(create(:user))
      end

      it "downloads pdf" do
        get collection_product_care_label_path(collection, product, size: "M", orientation: "normal_flipped")

        expect(response).to have_http_status(:success)
        expect(response.media_type).to eq "application/pdf"
        expect(response.headers["Content-Disposition"]).to include("attachment", "PRODUCT-123_care_label.pdf")
        expect(PDF::Inspector::Text.analyze(response.body).strings).to include("SIZE M")
      end

      it "returns bad request without size" do
        get collection_product_care_label_path(collection, product, orientation: "normal_flipped")

        expect(response).to have_http_status(:bad_request)
      end

      it "returns bad request with unknown size" do
        get collection_product_care_label_path(collection, product, size: "thisdoesntexist",
                                                                    orientation: "normal_flipped")

        expect(response).to have_http_status(:bad_request)
      end

      it "returns bad request without orientation" do
        get collection_product_care_label_path(collection, product, size: "M")

        expect(response).to have_http_status(:bad_request)
      end

      it "returns bad request with unknown orientation" do
        get collection_product_care_label_path(collection, product, size: "M", orientation: "thisdoesntexist")

        expect(response).to have_http_status(:bad_request)
      end

      it "returns not found for product of other collection" do
        get collection_product_care_label_path(create(:collection), product, size: "M", orientation: "normal_flipped")

        expect(response).to have_http_status(:not_found)
      end
    end
  end
end
