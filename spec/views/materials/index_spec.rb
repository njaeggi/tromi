# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Materials::Index do
  let!(:fabric) { create(:fabric) }
  subject(:html) { described_class.new(materials: Material.order(:name)).render_in(view_context) }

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

  it "renders materials table" do
    expect(page).to have_link("Black Washed Denim", href: material_path(fabric))
  end
end
