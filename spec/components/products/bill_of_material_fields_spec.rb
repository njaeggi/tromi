# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Products::BillOfMaterialFields do
  let(:fabric) { build_stubbed(:fabric, sku: "FABRIC-1") }
  let(:thread) { build_stubbed(:thread, sku: "THREAD-1") }
  let(:bill_of_material) { build(:bill_of_material, material: thread, quantity: 2.5) }

  subject(:html) do
    Components::Ui::Form.new(model: bill_of_material, path: collections_path) do |form|
      form.render described_class.new(form:, materials: [fabric, thread])
    end.render_in(view_context)
  end

  it "renders material select" do
    expect(page).to have_select(
      "Material",
      options: ["Please select", "Black Washed Denim (FABRIC-1)", "Silk Thread (THREAD-1)"],
      selected: "Silk Thread (THREAD-1)"
    )
  end

  it "renders quantity field" do
    expect(page).to have_field("Quantity", with: "2.5")
  end
end
