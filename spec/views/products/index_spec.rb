# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Products::Index do
  let(:product) { create(:product) }
  subject(:html) do
    described_class.new(products: Product.includes(bill_of_materials: :material)).render_in(view_context)
  end

  before do
    create(:bill_of_material, product:, material: create(:fabric, unit_cost: 10.5), quantity: 2.5)
    create(:bill_of_material, product:, material: create(:thread, unit_cost: 41.25), quantity: 0.2)
  end

  it "renders title" do
    expect(page).to have_selector("h1", text: "Products")
  end

  it "renders new button" do
    expect(page).to have_link("New", href: new_product_path)
  end

  it "renders name and sku as link to product" do
    expect(page).to have_link("Denim Jacket#{product.sku}", href: product_path(product))
  end

  it "formats material cost as currency" do
    expect(page).to have_selector("td", text: "CHF 34.50")
  end
end
