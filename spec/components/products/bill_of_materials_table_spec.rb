# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Products::BillOfMaterialsTable do
  let(:product) { create(:product) }
  let(:fabric) { create(:fabric) }
  subject(:html) do
    described_class.new(bill_of_materials: product.bill_of_materials.includes(:material)).render_in(view_context)
  end

  before do
    create(:bill_of_material, product:, material: fabric, quantity: 2.5, position: 0)
  end

  it "renders table headers" do
    expect(page).to have_selector("th", text: "Material")
    expect(page).to have_selector("th", text: "Composition")
    expect(page).to have_selector("th", text: "Quantity")
    expect(page).to have_selector("th", text: "Cost / unit")
    expect(page).to have_selector("th", exact_text: "Cost")
  end

  it "renders records" do
    expect(page).to have_selector("td", text: "Black Washed Denim#{fabric.sku}")
    expect(page).to have_selector("td", exact_text: "100% Wool")
    expect(page).to have_selector("td", exact_text: "2.5 m")
    expect(page).to have_selector("td", exact_text: "CHF 10.50 /m")
    expect(page).to have_selector("td", exact_text: "CHF 26.25")
  end
end
