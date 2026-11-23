# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Consumptions::BarChart do
  subject(:html) do
    described_class.new(
      months: [
        Materials::ConsumptionCalculator::Month.new(date: Date.new(2026, 1, 1), total: 3481.5.to_d),
        Materials::ConsumptionCalculator::Month.new(date: Date.new(2026, 2, 1), total: 120.to_d)
      ],
      selected: Date.new(2026, 2, 1),
      turbo_frame: "month_overview"
    ).render_in(view_context)
  end

  it "renders months" do
    expect(page).to have_selector("span", exact_text: "Jan")
    expect(page).to have_selector("span", exact_text: "Feb")
  end

  it "renders currency points" do
    expect(page).to have_element(:span, exact_text: "CHF 0", style: "bottom: 0.0%")
    expect(page).to have_element(:span, exact_text: "CHF 2'000", style: "bottom: 33.33%")
    expect(page).to have_element(:span, exact_text: "CHF 4'000", style: "bottom: 66.67%")
    expect(page).to have_element(:span, exact_text: "CHF 6'000", style: "bottom: 100.0%")
  end

  it "renders costs as bar heights" do
    expect(page).to have_element(:div, style: "height: 58.03%", exact_text: "3481.5")
    expect(page).to have_element(:div, style: "height: 2.0%", exact_text: "120.0")
  end

  it "links bars to month" do
    expect(page).to have_link(href: "/?month=1&year=2026", exact_text: "3481.5")
    expect(page).to have_element(:a, href: "/?month=2&year=2026",
                                     data: { turbo_frame: "month_overview" },
                                     aria: { current: "true" })
  end
end
