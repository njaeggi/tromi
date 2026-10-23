# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Settings::Edit do
  let(:setting) { create(:setting) }
  subject(:html) { described_class.new(setting:).render_in(view_context) }

  it "renders form" do
    expect(page).to have_element(:form, action: "/settings")
    expect(page).to have_field("Brand name", type: "text")
    expect(page).to have_field("Brand code", type: "text")
    expect(page).to have_field("Brand logo", type: "file")
    expect(page).to have_field("Product SKU pattern", type: "text")
    expect(page).to have_button("Save")
  end

  it "renders groups" do
    expect(page).to have_selector("section h2", text: "Brand")
    expect(page).to have_selector("section h2", text: "Product SKUs")
    expect(page).to have_text("Automatically generate SKUs for products based on a pattern.")
  end
end
