# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Users::Activations", type: :request do
  let(:user) { create(:user) }

  context "when authenticated" do
    before do
      sign_in_as(create(:user))
    end

    describe "POST#create" do
      it "activates user" do
        user.deactivate!

        post user_activation_path(user)

        expect(response).to redirect_to(users_path)
        expect(flash[:notice]).to eq("Tony Tromi has been activated.")
        expect(user.reload).to be_active
      end
    end

    describe "DELETE#destroy" do
      it "deactivates user" do
        delete user_activation_path(user)

        expect(response).to redirect_to(users_path)
        expect(flash[:notice]).to eq("Tony Tromi has been deactivated.")
        expect(user.reload).not_to be_active
      end

      it "returns not found for unknown user" do
        delete user_activation_path(user_id: 0)

        expect(response).to have_http_status(:not_found)
      end
    end
  end

  context "when unauthenticated" do
    describe "POST#create" do
      it "redirects to sign in" do
        post user_activation_path(user)

        expect(response).to redirect_to(new_session_path)
      end
    end

    describe "DELETE#destroy" do
      it "redirects to sign in" do
        delete user_activation_path(user)

        expect(response).to redirect_to(new_session_path)
      end
    end
  end
end
