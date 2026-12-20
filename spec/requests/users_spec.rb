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
end
