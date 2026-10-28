# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Materials::Index do
  let(:fabric) { create(:fabric, quantity: 127.50000) }
  subject(:html) { described_class.new(materials: Material.order(:name)).render_in(view_context) }

  before do
    fabric
  end

  it "renders name and sku" do
    expect(page).to have_selector("td", text: "Black Washed Denim#{fabric.sku}")
  end

  it "formats quantity with unit without trailing zeros" do
    expect(page).to have_selector("td", exact_text: "127.5 m")
  end

  it "formats unit cost as currency per unit" do
    expect(page).to have_selector("td", exact_text: "CHF 10.50 /m")
  end

  it "renders new menu button with material type options" do
    expect(page).to have_selector("details summary", text: "New")
    expect(page).to have_link("Button", href: new_material_path(type: "Material::Button"), visible: false)
    expect(page).to have_link("Fabric", href: new_material_path(type: "Material::Fabric"), visible: false)
    expect(page).to have_link("Ribbon", href: new_material_path(type: "Material::Ribbon"), visible: false)
    expect(page).to have_link("Trim", href: new_material_path(type: "Material::Trim"), visible: false)
  end

  it "renders bulk qr code download button" do
    expect(page).to have_element(:a, href: qr_codes_materials_path, data: { turbo: "false" }, text: "QR codes")
  end

  it "renders qr code download button in action cell" do
    expect(page).to have_element(:a, href: material_qr_code_path(fabric), data: { turbo: "false" })
  end

  it "renders edit button in action cell" do
    expect(page).to have_link(href: edit_material_path(fabric))
  end

  it "renders overflow actions in menu" do
    expect(page).to have_element(:form, method: "post", action: material_path(fabric), visible: false)
    expect(page).to have_button("Delete…", visible: false)
  end
end
