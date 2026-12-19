# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Materials::Deductions::New do
  let(:material) { create(:fabric, quantity: 12.5) }
  let(:quantity_log) { material.quantity_logs.new }
  subject(:html) { described_class.new(material:, quantity_log:).render_in(view_context) }

  it "renders material with current quantity" do
    expect(page).to have_selector("div", exact_text: "Black Washed Denim")
    expect(page).to have_selector("div", exact_text: material.sku)
    expect(page).to have_selector("div", exact_text: "Current stock")
    expect(page).to have_text("12.5 m")
  end

  it "renders deduction keypad" do
    expect(page).to have_element(:form, action: material_deductions_path(material), data: { controller: "keypad" })
    expect(page).to have_button("Deduct", disabled: true)
  end

  context "with quantity" do
    let(:quantity_log) { material.quantity_logs.new(quantity: 20) }

    it "renders entered amount" do
      expect(page).to have_text("20m")
    end
  end

  it "renders layout without navigation" do
    allow(view_context).to receive(:authenticated?).and_return(true)

    expect(page).to have_text("Tromi")
    expect(page).to have_no_button("Sign out")
    expect(page).to have_no_selector("nav")
  end
end
