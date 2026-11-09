# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Products::Table do
  let(:product) { create(:product) }
  let(:collection) { product.collection }
  subject(:html) do
    described_class.new(collection:, products: collection.products.includes(bill_of_materials: :material))
                   .render_in(view_context)
  end

  before do
    create(:bill_of_material, product:, material: create(:fabric, unit_cost: 10.5), quantity: 2.5)
    create(:bill_of_material, product:, material: create(:ribbon, unit_cost: 41.25), quantity: 0.2)
  end

  it "renders table headers" do
    expect(page).to have_selector("th", text: "Product / SKU")
    expect(page).to have_selector("th", text: "Material cost")
  end

  it "renders records" do
    expect(page).to have_selector("td", text: "Denim Jacket#{product.sku}")
    expect(page).to have_link(href: collection_product_path(collection, product))
    expect(page).to have_selector("td", text: "CHF 34.50")
  end

  it "renders actions" do
    expect(page).to have_link(href: edit_collection_product_path(collection, product))
    expect(page).to have_element(
      :form, method: "post", action: collection_product_path(collection, product), visible: false
    )
    expect(page).to have_button("Delete…", visible: false)
  end
end
