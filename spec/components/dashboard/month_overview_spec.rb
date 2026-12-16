# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Dashboard::MonthOverview do
  subject(:html) do
    described_class.new(
      month: Date.new(2026, 1, 1),
      material_totals: [
        Materials::ConsumptionCalculator::MaterialTotal.new(material: build(:fabric), quantity: 2.to_d, total: 21.to_d)
      ]
    ).render_in(view_context)
  end

  it "renders month navigation" do
    expect(page).to have_text "January 2026"
    expect(page).to have_text "1 – 31 Jan 2026"
    expect(page).to have_link(href: "/?month=12&year=2025")
    expect(page).to have_link(href: "/?month=2&year=2026")
  end

  it "renders material breakdown" do
    expect(page).to have_content("Consumption")
    expect(page).to have_content("Black Washed Denim")
    expect(page).to have_content("CHF 21.00")
  end
end
