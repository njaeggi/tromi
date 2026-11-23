# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Dashboard::Show do
  subject(:html) do
    described_class.new(
      monthly_costs: [Materials::ConsumptionCalculator::Month.new(date: Date.new(2026, 1, 1), total: 21.to_d)],
      month: Date.new(2026, 1, 1),
      month_cost: 42.5.to_d
    ).render_in(view_context)
  end

  it "renders title" do
    expect(page).to have_selector("h1", text: "Dashboard")
  end

  it "renders cost of materials consumed this month" do
    expect(page).to have_selector("turbo-frame#month_overview", text: "CHF 42.50")
  end

  it "renders monthly costs chart with selected month" do
    expect(page).to have_selector("section h2", text: "Consumption per month")
    expect(page).to have_element(:a, href: "/?month=1&year=2026",
                                     aria: { current: "true" },
                                     data: { turbo_frame: "month_overview" })
  end

  it "renders chart above stats" do
    expect(html).to match(/Consumption per month.*CHF 42.50/m)
  end
end
