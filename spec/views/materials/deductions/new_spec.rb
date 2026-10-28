# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Materials::Deductions::New do
  let(:material) { create(:fabric, quantity: 12.5) }
  subject(:html) do
    described_class.new(material:, quantity_log: material.quantity_logs.new).render_in(view_context)
  end

  it "renders material with current quantity" do
    expect(page).to have_selector("div", exact_text: "Black Washed Denim")
    expect(page).to have_selector("div", exact_text: material.sku)
    expect(page).to have_text("12.5 m")
  end

  it "renders deduction form" do
    expect(page).to have_element(:form, action: material_deduct_path(material))
    expect(page).to have_field("Quantity to deduct", type: "number")
    expect(page).to have_selector("div.input-field span", exact_text: "m")
    expect(page).to have_button("Deduct")
  end

  it "renders minimal layout without navigation" do
    allow(view_context).to receive(:authenticated?).and_return(true)

    expect(page).to have_no_selector("header")
  end
end
