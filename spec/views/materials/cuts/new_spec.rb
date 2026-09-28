# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Materials::Cuts::New do
  let(:material) { create(:fabric, quantity: 12.5) }
  subject(:html) do
    described_class.new(material:, quantity_log: material.quantity_logs.new).render_in(view_context)
  end

  it "renders material with current quantity" do
    expect(page).to have_selector("h1", text: "Black Washed Denim")
    expect(page).to have_text(material.sku)
    expect(page).to have_text("12.5")
  end

  it "renders cut form" do
    expect(page).to have_selector("form[action=\"#{cut_path(material)}\"]")
    expect(page).to have_field("Quantity to cut", type: "number")
    expect(page).to have_button("Cut")
  end
end
