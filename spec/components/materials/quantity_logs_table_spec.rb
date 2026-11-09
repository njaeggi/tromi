# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Materials::QuantityLogsTable do
  let(:quantity_log) { create(:material_quantity_log, quantity: 2.5) }
  subject(:html) { described_class.new(quantity_logs: [quantity_log]).render_in(view_context) }

  it "renders table headers" do
    expect(page).to have_selector("th", text: "Date")
    expect(page).to have_selector("th", text: "Material / SKU")
    expect(page).to have_selector("th", text: "Quantity")
    expect(page).to have_selector("th", text: "Total cost")
    expect(page).to have_selector("th", text: "User")
  end

  it "renders records" do
    expect(page).to have_selector("td", text: "Black Washed Denim#{quantity_log.material.sku}")
    expect(page).to have_selector("td", exact_text: "2.5 m")
    expect(page).to have_selector("td", exact_text: "CHF 26.25")
    expect(page).to have_selector("td", exact_text: quantity_log.user.email_address)
  end
end
