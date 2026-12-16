# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Dashboard::MonthOverview do
  subject(:html) do
    described_class.new(
      material_totals: [
        Materials::ConsumptionCalculator::MaterialTotal.new(material: build(:fabric), quantity: 2.to_d, total: 21.to_d)
      ]
    ).render_in(view_context)
  end

  it "renders material breakdown" do
    expect(page).to have_content("Consumption")
    expect(page).to have_content("Black Washed Denim")
    expect(page).to have_content("CHF 21.00")
  end
end
