# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Collections::Show do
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

  it "renders title with back link" do
    expect(page).to have_selector("h1", text: "Fall/Winter 2019 Larry")
    expect(page).to have_link("Collections", href: collections_path)
  end

  it "renders action buttons" do
    expect(page).to have_link("Edit", href: edit_collection_path(collection))
    expect(page).to have_element(:form, method: "post", action: collection_path(collection), visible: false)
    expect(page).to have_button("Delete…", visible: false)
    expect(page).to have_link("New product", href: new_collection_product_path(collection))
  end

  it "renders products table" do
    expect(page).to have_selector("td", text: "Denim Jacket#{product.sku}")
    expect(page).to have_selector("td", text: "CHF 34.50")
    expect(page).to have_link(href: collection_product_path(collection, product))
    expect(page).to have_link(href: edit_collection_product_path(collection, product))
    expect(page).to have_element(
      :form, method: "post", action: collection_product_path(collection, product), visible: false
    )
    expect(page).to have_button("Delete…", visible: false)
  end
end
