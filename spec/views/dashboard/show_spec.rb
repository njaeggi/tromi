# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Dashboard::Show do
  include ActiveSupport::Testing::TimeHelpers

  subject(:html) { described_class.new.render_in(view_context) }

  let(:fabric) { create(:fabric, quantity: 10, unit_cost: 10.5) }
  let(:trim) { create(:trim, quantity: 2310, unit_cost: 0.3) }

  around do |example|
    travel_to(Time.zone.local(2026, 2, 15)) { example.run }
  end

  before do
    create(:material_quantity_log, material: fabric, quantity: 2, created_at: Time.zone.local(2026, 2, 1))
    create(:material_quantity_log, material: trim, quantity: 100, created_at: Time.zone.local(2026, 1, 31))
  end

  it "renders title" do
    expect(page).to have_selector("h1", text: "Dashboard")
  end

  it "renders cost of materials consumed this month" do
    expect(page).to have_selector("section", text: "Consumption this month")
    expect(page).to have_selector("section", text: "Total cost of materials used this month")
    expect(page).to have_selector("section", text: "CHF 21.00")
  end

  it "renders stock value" do
    expect(page).to have_selector("section", text: "Stock value")
    expect(page).to have_selector("section", text: "Current value of all materials in stock")
    expect(page).to have_selector("section", text: "CHF 798.00")
  end
end
