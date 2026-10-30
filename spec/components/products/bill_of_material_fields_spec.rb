# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Products::BillOfMaterialFields do
  let(:fabric) { build_stubbed(:fabric, sku: "FABRIC-1") }
  let(:ribbon) { build_stubbed(:ribbon, sku: "RIBBON-1") }
  let(:bill_of_material) { build(:bill_of_material, material: ribbon, quantity: 2.5) }

  subject(:html) do
    Components::Ui::Form.new(model: bill_of_material, path: collections_path) do |form|
      form.render described_class.new(form:, materials: [fabric, ribbon])
    end.render_in(view_context)
  end

  it "renders material select" do
    expect(page).to have_select(
      "Material",
      options: ["Please select", "Black Washed Denim (FABRIC-1)", "Cotton Twill Ribbon (RIBBON-1)"],
      selected: "Cotton Twill Ribbon (RIBBON-1)"
    )
  end

  it "renders care label name field" do
    expect(page).to have_field("Name on care label", type: "text")
    expect(page).to have_text(
      "Printed on the care label instead of the material name. Leave empty to use the material name."
    )
  end

  it "renders quantity field" do
    expect(page).to have_field("Quantity", with: "2.5")
  end
end
