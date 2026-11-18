# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Materials::QuantityLogsTable do
  let(:quantity_log) { create(:material_quantity_log, quantity: 2.5) }
  let(:current_order) { Orderable::CurrentOrder.new(key: :date, direction: "desc") }
  subject(:html) { described_class.new(quantity_logs: [quantity_log], current_order:).render_in(view_context) }

  before do
    view_context.request.path_parameters = { controller: "materials/quantity_logs", action: "index" }
  end

  it "renders table headers" do
    expect(page).to have_link("Date", href: "/quantity_logs?order=date&order_direction=asc")
    expect(page).to have_selector("th", exact_text: "Material / SKU")
    expect(page).to have_link("Quantity", href: "/quantity_logs?order=quantity&order_direction=asc")
    expect(page).to have_link("Total cost", href: "/quantity_logs?order=total_cost&order_direction=asc")
    expect(page).to have_selector("th", exact_text: "User")
    expect(page).to have_no_link("Material / SKU")
    expect(page).to have_no_link("User")
  end

  it "renders records" do
    expect(page).to have_selector("td", text: "Black Washed Denim (#{quantity_log.material.sku})")
    expect(page).to have_selector("td", exact_text: "2.5 m")
    expect(page).to have_selector("td", exact_text: "CHF 26.25")
    expect(page).to have_selector("td", exact_text: quantity_log.user.email_address)
  end
end
