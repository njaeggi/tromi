# frozen_string_literal: true

require "rails_helper"

RSpec.describe "session expiry", type: :system do
  let(:user) { create(:user) }

  before do
    visit new_session_path
    fill_in "Email address", with: user.email_address
    fill_in "Password", with: "password123456789"
    click_on "Sign in"

    expect(page).to have_selector("nav")
  end

  it "breaks out of frame to login" do
    user.sessions.destroy_all

    click_on "Materials", match: :first

    expect(page).to have_field("Email address")
    expect(page).to have_no_selector("nav")
  end
end
