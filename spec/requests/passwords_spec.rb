# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Passwords", type: :request do
  let(:user) { create(:user) }

  describe "GET#new" do
    it "renders form" do
      get new_password_path

      expect(response).to have_http_status(:success)
      expect(response.body).to include("Forgot your password?")
    end
  end

  describe "POST#create" do
    it "sends reset mail" do
      expect do
        post passwords_path, params: { email_address: user.email_address }
      end.to have_enqueued_mail(UserMailer, :password_reset).with(user)

      expect(response).to redirect_to(new_session_path)
      expect(flash[:notice]).to eq("If an account exists for this email address, a reset link has been sent.")
    end

    it "sends no mail with unknown email address" do
      expect do
        post passwords_path, params: { email_address: "missing@example.com" }
      end.not_to have_enqueued_mail

      expect(response).to redirect_to(new_session_path)
      expect(flash[:notice]).to eq("If an account exists for this email address, a reset link has been sent.")
    end

    it "sends no mail for deactivated user" do
      user.deactivate!

      expect do
        post passwords_path, params: { email_address: user.email_address }
      end.not_to have_enqueued_mail

      expect(response).to redirect_to(new_session_path)
      expect(flash[:notice]).to eq("If an account exists for this email address, a reset link has been sent.")
    end
  end

  describe "GET#edit" do
    it "renders form" do
      get edit_password_path(user.password_reset_token)

      expect(response).to have_http_status(:success)
      expect(response.body).to include("Update your password")
    end

    it "redirects with invalid token" do
      get edit_password_path("iamtryingtogetinplsplspls")

      expect(response).to redirect_to(new_password_path)
      expect(flash[:alert]).to eq("Password reset link is invalid, has expired or the account is deactivated.")
    end

    it "redirects if user is deactivated" do
      token = user.password_reset_token
      user.deactivate!

      get edit_password_path(token)

      expect(response).to redirect_to(new_password_path)
      expect(flash[:alert]).to eq("Password reset link is invalid, has expired or the account is deactivated.")
    end
  end

  describe "PUT#update" do
    let(:token) { user.password_reset_token }

    it "resets password and signs out everywhere" do
      user.sessions.create!

      expect do
        put password_path(token), params: {
          password: "supersecurepassword",
          password_confirmation: "supersecurepassword"
        }
      end.to(change { user.reload.password_digest })

      expect(user.sessions).to be_empty
      expect(response).to redirect_to(new_session_path)
      expect(flash[:notice]).to eq("Your password has been reset.")
    end

    it "does not reset with non matching passwords" do
      expect do
        put password_path(token), params: {
          password: "supersecurepassword",
          password_confirmation: "iforgotmyfirstpasswordinput"
        }
      end.not_to(change { user.reload.password_digest })

      expect(response).to redirect_to(edit_password_path(token))
      expect(flash[:alert]).to eq("Password confirmation doesn't match Password")
    end

    it "does not reset with empty password" do
      expect do
        put password_path(token), params: {
          password: "",
          password_confirmation: ""
        }
      end.not_to(change { user.reload.password_digest })

      expect(response).to redirect_to(edit_password_path(token))
      expect(flash[:alert]).to eq("Password can't be blank")
    end
  end
end
