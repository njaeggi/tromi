# frozen_string_literal: true

require "rails_helper"

RSpec.describe "ordered table", type: :system do
  let(:user) { create(:user) }

  before do
    create_list(:material_quantity_log, 20, user:)
    create(:material_quantity_log, material: create(:fabric, name: "Alpaca Wool"), user:, created_at: 100.years.ago)

    sign_in_as(user)
    visit quantity_logs_path
  end

  it "orders records and advances url" do
    expect(page).to have_no_content("Alpaca Wool") # it is on second page

    within("turbo-frame#table_frame") { click_on "Date" }

    expect(page).to have_selector("tbody tr:first-child", text: "Alpaca Wool")
    expect(page).to have_current_path(quantity_logs_path(order: "date", order_direction: "asc"))

    within("turbo-frame#table_frame") { click_on "Date" }

    expect(page).to have_no_content("Alpaca Wool") # it is on second page
    expect(page).to have_current_path(quantity_logs_path(order: "date", order_direction: "desc"))
  end

  it "keeps order on pagination change" do
    within("turbo-frame#table_frame") { click_on "Date" }

    expect(page).to have_selector("tbody tr:first-child", text: "Alpaca Wool")

    within("turbo-frame#table_frame") { click_on "2" }

    expect(page).to have_content("Showing 21–21 of 21")
    expect(page).to have_no_content("Alpaca Wool")
    expect(page).to have_current_path(quantity_logs_path(order: "date", order_direction: "asc", page: 2))
  end
end
