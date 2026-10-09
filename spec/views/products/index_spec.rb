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

  it "renders name and sku" do
    expect(page).to have_selector("td", text: "Denim Jacket#{product.sku}")
  end

  it "formats material cost as currency" do
    expect(page).to have_selector("td", text: "CHF 34.50")
  end

  it "renders edit button in action cell" do
    expect(page).to have_selector("a[href=\"#{edit_product_path(product)}\"]")
  end

  it "renders destroy button in action cell" do
    expect(page).to have_selector(
      "form[method=\"post\"][action=\"#{product_path(product)}\"] input[name=\"_method\"][value=\"delete\"]",
      visible: false
    )
    expect(page).to have_selector("button[data-turbo-confirm=\"Are you sure you want to delete this?\"]")
  end
end
