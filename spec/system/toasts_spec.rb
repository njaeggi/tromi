# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Toasts", type: :system do
  before do
    stub_const("Components::Ui::Flash::TOAST_DELAY", 1_000)

    visit new_session_path
    fill_in "Email address", with: "unknown@example.com"
    fill_in "Password", with: "wrongpassword"
    click_on "Sign in"
  end

  it "shows message" do
    expect(page).to have_selector("[role=\"alert\"]", text: "Try another email address or password.")
  end

  it "dismisses on click" do
    find("[role=\"alert\"] button").click

    expect(page).to have_no_selector("[role=\"alert\"]")
  end

  it "dismisses after delay" do
    expect(page).to have_selector("[role=\"alert\"]")

    using_wait_time(2) do
      expect(page).to have_no_selector("[role=\"alert\"]")
    end
  end
end
