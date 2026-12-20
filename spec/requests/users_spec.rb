# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Users", type: :request do
  let(:user) { create(:user) }

  before do
    sign_in_as(user)
  end

  describe "GET#index" do
    it "renders users ordered by last name and first name" do
      create(:user, first_name: "Anna", last_name: "Zeller")
      create(:user, first_name: "Zoe", last_name: "Amsler")
      create(:user, first_name: "Anna", last_name: "Amsler")

      get users_path

      expect(response).to have_http_status(:success)
      expect(response.body).to match(/Anna Amsler.*Zoe Amsler.*Tony Tromi.*Anna Zeller/m)
    end
  end

  describe "GET#new" do
    it "renders form" do
      get new_user_path

      expect(response).to have_http_status(:success)
      expect(response.body).to include("action=\"/users\"")
    end
  end

  describe "POST#create" do
    it "creates user" do
      expect do
        post users_path, params: {
          user: {
            first_name: "Foo",
            last_name: "Boo",
            email_address: "foo@tromi.local"
          }
        }
      end.to change(User, :count).by(1)

      expect(User.last).to have_attributes(
        first_name: "Foo",
        last_name: "Boo",
        email_address: "foo@tromi.local"
      )
      expect(User.last.password_digest).to be_present

      expect(response).to redirect_to(users_path)
      follow_redirect!
      expect(response.body).to include("Foo Boo has been created.")
    end

    it "renders form again when invalid" do
      expect do
        post users_path, params: { user: { first_name: "" } }
      end.not_to change(User, :count)

      expect(response).to have_http_status(:unprocessable_content)
      expect(response.body).to include("be blank")
    end
  end

  describe "GET#edit" do
    it "renders form" do
      get edit_user_path(user)

      expect(response).to have_http_status(:success)
      expect(response.body).to include("action=\"#{user_path(user)}\"")
    end
  end

  describe "PATCH#update" do
    it "updates user" do
      patch user_path(user), params: {
        user: {
          first_name: "Foo",
          last_name: "Boo",
          email_address: "foo@tromi.local"
        }
      }

      expect(user.reload).to have_attributes(
        first_name: "Foo",
        last_name: "Boo",
        email_address: "foo@tromi.local"
      )

      expect(response).to redirect_to(users_path)
      follow_redirect!
      expect(response.body).to include("Foo Boo has been updated.")
    end

    it "renders form again when invalid" do
      patch user_path(user), params: { user: { first_name: "" } }

      expect(response).to have_http_status(:unprocessable_content)
      expect(response.body).to include("be blank")
    end
  end
end
