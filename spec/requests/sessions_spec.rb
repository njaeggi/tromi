# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Sessions", type: :request do
  let(:user) { create(:user) }

  describe "GET#new" do
    it "renders successfully" do
      get new_session_path
      expect(response).to have_http_status(:success)
    end

    it "requires full page reload even for turbo frame request" do
      get new_session_path, headers: { "Turbo-Frame" => "main_content" }

      expect(response.body).to include("<meta name=\"turbo-visit-control\" content=\"reload\">")
    end

    it "redirects to dashboard when signed in" do
      sign_in_as(user)

      get new_session_path

      expect(response).to redirect_to(root_path)
    end
  end

  describe "POST#create" do
    it "signs in with valid credentials" do
      expect do
        post session_path, params: { email_address: user.email_address, password: "password123456789" }
      end.to(change { user.reload.last_sign_in_at })

      expect(response).to redirect_to(root_path)
      expect(cookies[:session_id]).to be_present
    end

    it "does not sign in with invalid credentials" do
      expect do
        post session_path, params: { email_address: user.email_address, password: "wrong" }
      end.not_to(change { user.reload.last_sign_in_at })

      expect(response).to redirect_to(new_session_path)
      expect(cookies[:session_id]).to be_nil

      follow_redirect!

      expect(response.body).to include("Try another email address or password.")
    end

    it "does not sign in deactivated user" do
      user.deactivate!

      expect do
        post session_path, params: { email_address: user.email_address, password: "password123456789" }
      end.not_to(change { user.reload.last_sign_in_at })

      expect(response).to redirect_to(new_session_path)
      expect(cookies[:session_id]).to be_nil
    end
  end

  describe "DELETE#destroy" do
    it "signs out" do
      sign_in_as(user)

      delete session_path

      expect(response).to redirect_to(new_session_path)
      expect(cookies[:session_id]).to be_blank
    end
  end
end
