# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Products::Form do
  let(:collection) { create(:collection) }
  let(:product) { build(:product, collection:) }
  let(:materials) { [build(:fabric, sku: "FABRIC-1")] }

  subject(:html) do
    described_class.new(
      product:,
      materials:,
      path: collection_products_path(collection)
    ).render_in(view_context)
  end

  it "renders product fields" do
    product.bill_of_materials.build(material: materials.first, quantity: 2.5)

    expect(page).to have_field("Name")
    expect(page).to have_field("SKU")
    expect(page).to have_no_field("SKU number")
    expect(page).to have_select("Line", with_options: ["Menswear", "Womenswear", "Unisex", "Kids", "Accessories"])
    expect(page).to have_select("Manufacturing country", with_options: ["Portugal", "Switzerland"])

    expect(page).to have_button("Add entry")
    expect(page).to have_select(
      "product[bill_of_materials_attributes][0][material_id]", selected: "Black Washed Denim (FABRIC-1)"
    )

    expect(page).to have_select("Washing")
    expect(page).to have_select("Bleaching")
    expect(page).to have_select("Tumble drying")
    expect(page).to have_select("Ironing")
    expect(page).to have_select("Professional cleaning")
  end

  it "renders groups" do
    expect(page).to have_selector("section h2", text: "Details")
    expect(page).to have_selector("section h2", text: "Materials")
    expect(page).to have_selector("section h2", text: "Care")
  end

  it "renders sku number instead of sku with sku pattern" do
    create(:setting, product_sku_pattern: "PRODUCT-{sku_number}")

    expect(page).to have_field("SKU number")
    expect(page).to have_no_field("SKU", exact: true)
  end

  it "renders submit button" do
    expect(page).to have_button("Save")
  end

  it "renders cancel link to collection" do
    expect(page).to have_link("Cancel", href: collection_path(collection))
  end
end
