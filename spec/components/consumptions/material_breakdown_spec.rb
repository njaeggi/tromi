# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Consumptions::MaterialBreakdown do
  subject(:html) do
    described_class.new(
      materials: [
        material_total.new(material: build(:fabric), quantity: 112.7.to_d, total: 300.to_d),
        material_total.new(material: build(:button), quantity: 580.to_d, total: 100.to_d)
      ]
    ).render_in(view_context)
  end

  let(:material_total) { Materials::ConsumptionCalculator::MaterialTotal }

  it "renders title and total" do
    expect(page).to have_selector("section h2", exact_text: "Consumption")
    expect(page).to have_content("TotalCHF 400.00")
  end

  it "renders materials in order" do
    expect(html).to match(/Black Washed Denim.*Corozo Button/m)
  end
end
