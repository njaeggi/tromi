# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Dashboard::Show do
  subject(:html) do
    described_class.new(
      monthly_costs: [Materials::ConsumptionCalculator::Month.new(date: Date.new(2026, 1, 1), total: 21.to_d)],
      month_cost: 42.5.to_d,
      recent_quantity_logs: [build(:material_quantity_log, created_at: Time.current)]
    ).render_in(view_context)
  end

  before do
    create(:fabric, quantity: 10, unit_cost: 10.5)
    create(:trim, quantity: 2310, unit_cost: 0.3)
  end

  it "renders title" do
    expect(page).to have_selector("h1", text: "Dashboard")
  end

  it "renders cost of materials consumed this month" do
    expect(page).to have_selector("section", text: "Consumption this month")
    expect(page).to have_selector("section", text: "Total cost of materials used this month")
    expect(page).to have_selector("section", text: "CHF 42.50")
  end

  it "renders stock value" do
    expect(page).to have_selector("section", text: "Stock value")
    expect(page).to have_selector("section", text: "Current value of all materials in stock")
    expect(page).to have_selector("section", text: "CHF 798.00")
  end

  it "renders monthly costs chart" do
    expect(page).to have_selector("section h2", text: "Last 12 months")
    expect(page).to have_selector("section span", exact_text: "Jan")
  end

  it "renders recent transactions" do
    expect(page).to have_selector("section h2", text: "Recent transactions")
    expect(page).to have_selector("td", text: "Black Washed Denim")
    expect(page).to have_link("See all transactions", href: "/quantity_logs")
  end
end
