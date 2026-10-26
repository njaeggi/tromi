# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Materials::Show do
  let(:material) { create(:fabric) }
  subject(:html) { described_class.new(material:).render_in(view_context) }

  it "renders title" do
    expect(page).to have_selector("h1", text: "Black Washed Denim (#{material.sku})")
    expect(page).to have_link("Materials", href: materials_path)
    expect(page).to have_link(href: edit_material_path(material))
    expect(page).to have_element(:form, method: "post", action: material_path(material), visible: false)
    expect(page).to have_button("Delete…", visible: false)
  end

  it "renders stats" do
    expect(page).to have_selector("section", exact_text: "In stock10 m")
    expect(page).to have_selector("section", exact_text: "Unit costCHF 10.50")
    expect(page).to have_selector("section", exact_text: "Stock valueCHF 105.00")
  end
end
