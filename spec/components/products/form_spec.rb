# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Products::Form do
  let(:product) { build(:product) }
  let(:materials) { [build(:fabric, sku: "FABRIC-1")] }

  subject(:html) do
    described_class.new(product:, materials:, path: products_path).render_in(view_context)
  end

  it "renders product fields" do
    expect(page).to have_field("Name")
    expect(page).to have_field("SKU")
  end

  it "renders submit button" do
    expect(page).to have_button("Save")
  end

  it "renders bill of materials section" do
    product.bill_of_materials.build(material: materials.first, quantity: 2.5)

    expect(page).to have_selector("h2", text: "Materials")
    expect(page).to have_button("Add material")
    expect(page).to have_select(
      "product[bill_of_materials_attributes][0][material_id]", selected: "Black Washed Denim (FABRIC-1)"
    )
  end
end
