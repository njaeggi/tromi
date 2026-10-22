# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Collections", type: :request do
  let(:user) { create(:user) }
  let!(:collection) { create(:collection) }

  before do
    sign_in_as(user)
  end

  describe "GET#index" do
    it "renders collections" do
      get collections_path

      expect(response).to have_http_status(:success)
      expect(response.body).to include("Larry")
    end
  end

  describe "GET#show" do
    it "renders products of collection" do
      create(:product, collection:)
      create(:product, name: "Wool Coat")

      get collection_path(collection)

      expect(response).to have_http_status(:success)
      expect(response.body).to include("Denim Jacket")
      expect(response.body).not_to include("Wool Coat")
    end

    it "returns not found for unknown collection" do
      get collection_path(id: 0)

      expect(response).to have_http_status(:not_found)
    end
  end

  describe "GET#new" do
    it "renders form" do
      get new_collection_path

      expect(response).to have_http_status(:success)
      expect(response.body).to include("action=\"/collections\"")
    end
  end

  describe "POST#create" do
    it "creates collection" do
      expect do
        post collections_path, params: {
          collection: { name: "Sphinx", code: "23", edition: "S/S 2023" }
        }
      end.to change(Collection, :count).by(1)

      expect(Collection.last).to have_attributes(name: "Sphinx", code: "23", edition: "S/S 2023")

      expect(response).to redirect_to(collection_path(Collection.last))
      follow_redirect!
      expect(response.body).to include("S/S 2023 Sphinx has been created.")
    end

    it "renders form again when invalid" do
      expect do
        post collections_path, params: { collection: { name: "" } }
      end.not_to change(Collection, :count)

      expect(response).to have_http_status(:unprocessable_content)
      expect(response.body).to include("be blank")
    end
  end

  describe "GET#edit" do
    it "renders form" do
      get edit_collection_path(collection)

      expect(response).to have_http_status(:success)
      expect(response.body).to include("action=\"#{collection_path(collection)}\"")
    end
  end

  describe "PATCH#update" do
    it "updates collection" do
      patch collection_path(collection), params: {
        collection: { name: "Babel", code: "1", edition: "Drop 01" }
      }

      expect(collection.reload).to have_attributes(name: "Babel", code: "1", edition: "Drop 01")

      expect(response).to redirect_to(collection_path(collection))
      follow_redirect!
      expect(response.body).to include("Drop 01 Babel has been updated.")
    end

    it "renders form again when invalid" do
      patch collection_path(collection), params: { collection: { name: "" } }

      expect(response).to have_http_status(:unprocessable_content)
      expect(response.body).to include("be blank")
    end
  end

  describe "DELETE#destroy" do
    it "destroys collection" do
      expect do
        delete collection_path(collection)
      end.to change(Collection, :count).by(-1)
      expect(response).to redirect_to(collections_path)
      expect(response).to have_http_status(:see_other)

      follow_redirect!

      expect(response.body).to include("Fall/Winter 2019 Larry has been deleted.")
    end

    it "shows alert if destroy fails" do
      Collection.before_destroy do
        errors.add(:base, "Cannot be deleted because I want to")
        throw(:abort)
      end

      delete collection_path(collection)

      expect(response).to redirect_to(collection_path(collection))
      expect(response).to have_http_status(:see_other)
      follow_redirect!
      expect(response.body).to include("Cannot be deleted because I want to")
    end
  end
end
