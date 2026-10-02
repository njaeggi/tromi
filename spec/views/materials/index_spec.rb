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

  it "formats quantity without trailing zeros" do
    expect(page).to have_selector("td", text: "127.5")
  end

  it "formats unit cost as currency" do
    expect(page).to have_selector("td", text: "CHF 10.50")
  end

  it "renders new dropdown button with material type options" do
    expect(page).to have_selector("details summary", text: "New")
    expect(page).to have_link("Fabric", href: new_material_path(type: "Material::Fabric"), visible: false)
    expect(page).to have_link("Ribbon", href: new_material_path(type: "Material::Ribbon"), visible: false)
    expect(page).to have_link("Thread", href: new_material_path(type: "Material::Thread"), visible: false)
    expect(page).to have_link("Trim", href: new_material_path(type: "Material::Trim"), visible: false)
  end

  it "renders bulk qr code download button" do
    expect(page).to have_selector("a[href=\"#{material_qr_codes_path}\"][data-turbo=\"false\"]", text: "QR codes")
  end

  it "renders qr code download button in action cell" do
    expect(page).to have_selector("a[href=\"#{material_qr_code_path(fabric)}\"][data-turbo=\"false\"]")
  end

  it "renders edit button in action cell" do
    expect(page).to have_selector("a[href=\"#{edit_material_path(fabric)}\"]")
  end

  it "renders destroy button in action cell" do
    expect(page).to have_selector(
      "form[method=\"post\"][action=\"#{material_path(fabric)}\"] input[name=\"_method\"][value=\"delete\"]",
      visible: false
    )
    expect(page).to have_selector("button[data-turbo-confirm=\"Are you sure you want to delete this?\"]")
  end
end
