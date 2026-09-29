# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Products::Show do
  let(:product) { create(:product) }
  let(:fabric) { create(:fabric, unit_cost: 10.5) }
  subject(:html) { described_class.new(product: product.reload).render_in(view_context) }

  before do
    create(:bill_of_material, product:, material: fabric, quantity: 2.5)
    create(:bill_of_material, product:, material: create(:thread, unit_cost: 41.25), quantity: 0.2)
  end

  it "renders name and sku" do
    expect(page).to have_selector("h1", text: "Denim Jacket")
    expect(page).to have_selector("p", text: product.sku)
  end

  it "renders back link" do
    expect(page).to have_link("Products", href: products_path)
  end
end
