# frozen_string_literal: true

require "rails_helper"

RSpec.describe "paginated table", type: :system do
  let(:user) { create(:user) }
  let(:material) { create(:fabric, quantity: 100) }

  before do
    create_list(:material_quantity_log, 15, material:, user:)
    create(:material_quantity_log, material: create(:fabric, name: "Oldest Material"), user:, created_at: 100.years.ago)

    sign_in_as(user)
    visit quantity_logs_path
  end

  it "displays correct page information" do
    expect(page).to have_content("Showing 1–15 of 16")

    within("turbo-frame#table_frame") { click_on "2" }

    expect(page).to have_content("Showing 16–16 of 16")

    within("turbo-frame#table_frame") { click_on "1" }

    expect(page).to have_content("Showing 1–15 of 16")
  end

  it "replaces table and advances url on page change" do
    expect(page).to have_no_content("Oldest Material")

    within("turbo-frame#table_frame") { click_on "2" }

    expect(page).to have_content("Oldest Material")
    expect(page).to have_current_path(quantity_logs_path(page: 2))
  end
end
