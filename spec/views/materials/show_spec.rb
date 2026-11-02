# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Materials::Show do
  let(:material) do
    create(:fabric, created_at: Time.zone.local(2026, 1, 5, 9, 30), updated_at: Time.zone.local(2026, 2, 7, 14, 15))
  end
  subject(:html) { described_class.new(material:).render_in(view_context) }

  it "renders title" do
    expect(page).to have_selector("h1", text: "Black Washed Denim (#{material.sku})")
    expect(page).to have_link("Materials", href: materials_path)
    expect(page).to have_link(href: edit_material_path(material))
    expect(page).to have_element(:form, method: "post", action: material_path(material), visible: false)
    expect(page).to have_button("Delete…", visible: false)
    expect(page).to have_selector(
      "header p", exact_text: "Created January 05, 2026 09:30, Last updated February 07, 2026 14:15"
    )
  end

  it "renders stats" do
    expect(page).to have_selector("section", exact_text: "In stock10 m")
    expect(page).to have_selector("section", exact_text: "Unit costCHF 10.50 /m")
    expect(page).to have_selector("section", exact_text: "Stock valueCHF 105.00")
  end

  it "renders specifications" do
    expect(page).to have_selector("section h2", text: "Specifications")
    expect(page).to have_selector("section div", exact_text: "Composition100% Wool")
    expect(page).to have_selector("section div", exact_text: "Animal originNo")
    expect(page).to have_selector("section div", exact_text: "Width150 cm")
    expect(page).to have_selector("section div", exact_text: "Weight465 g/m²")
    expect(page).to have_selector("section div", exact_text: "TypeFabric")
    expect(page).to have_selector("section div", exact_text: "SKU#{material.sku}")
  end

  it "renders sourcing attributes" do
    expect(page).to have_selector("section h2", text: "Sourcing")
    expect(page).to have_selector("section div", exact_text: "ManufacturerPitti Raboni SRL")
    expect(page).to have_selector("section div", exact_text: "Minimum order quantity100")
    expect(page).to have_selector("section div", exact_text: "SupplierSylkre SRL")
    expect(page).to have_selector("section div", exact_text: "Supplier SKUSYL-7K4Q2")
    expect(page).to have_selector("section div", exact_text: "Country of originItaly")
  end
end
