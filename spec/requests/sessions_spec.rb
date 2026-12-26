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

    it "does not requre full page reload for normal request" do
      get new_session_path

      expect(response.body).not_to include("turbo-visit-control")
    end

    it "requires sign in when session is older than 30 days" do
      sign_in_as(user)
      Current.session.update!(created_at: 31.days.ago)

      get root_path

      expect(response).to redirect_to(new_session_path)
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
      expect(cookies.get_cookie("session_id").expires).to be_nil
    end

    it "keeps user signed in for 30 days with remember me" do
      post session_path, params: {
        email_address: user.email_address,
        password: "password123456789",
        remember_me: "1"
      }

      expect(cookies.get_cookie("session_id").expires).to be_within(1.minute).of(30.days.from_now)
    end

    it "does not sign in with invalid credentials" do
      expect do
        post session_path, params: { email_address: user.email_address, password: "wrong" }
      end.not_to(change { user.reload.last_sign_in_at })

      expect(response).to redirect_to(new_session_path)
      expect(cookies[:session_id]).to be_nil
      expect(flash[:alert]).to eq("Try another email address or password.")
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
