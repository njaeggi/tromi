# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Products::Show do
  let(:product) do
    create(:product, created_at: Time.zone.local(2026, 1, 5, 9, 30), updated_at: Time.zone.local(2026, 2, 7, 14, 15))
  end
  let(:collection) { product.collection }
  let(:fabric) { create(:fabric) }
  let(:ribbon) { create(:ribbon) }

  subject(:html) do
    described_class.new(
      product: Product.includes(bill_of_materials: :material).find(product.id)
    ).render_in(view_context)
  end

  before do
    create(:bill_of_material, product:, material: fabric, quantity: 2.5, position: 0)
    create(:bill_of_material, product:, material: ribbon, quantity: 0.2, position: 1)
  end

  it "renders title" do
    expect(page).to have_selector("h1", text: "Denim Jacket (#{product.sku})")
    expect(page).to have_link("Fall/Winter 2019 Larry", href: collection_path(collection))
    expect(page).to have_link(href: edit_collection_product_path(collection, product))
    expect(page).to have_element(
      :form, method: "post", action: collection_product_path(collection, product), visible: false
    )
    expect(page).to have_button("Delete…", visible: false)
    expect(page).to have_selector(
      "header p", exact_text: "Created January 05, 2026 09:30, Last updated February 07, 2026 14:15"
    )
  end

  it "renders export menu" do
    expect(page).to have_selector("details summary", text: "Export")
    expect(page).to have_element(:button, text: "Care label", commandfor: "care-label-dialog", visible: false)
    expect(page).to have_element(:dialog, id: "care-label-dialog", visible: false)
  end

  it "renders stats" do
    expect(page).to have_selector("section", exact_text: "Material costCHF 26.99")
    expect(page).to have_selector("section", exact_text: "LineUnisex")
    expect(page).to have_selector("section", exact_text: "Country of originSwitzerland")
  end

  it "renders bill of materials" do
    expect(page).to have_selector(
      "tbody tr", exact_text: "Black Washed Denim#{fabric.sku}100% Wool2.5 mCHF 10.50 /mCHF 26.25"
    )
    expect(page).to have_selector(
      "tbody tr", exact_text: "Cotton Twill Ribbon#{ribbon.sku}100% Cotton0.2 mCHF 3.70 /mCHF 0.74"
    )
  end
end
