# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Products::CareLabelDialog do
  let(:product) { create(:product, sku: "PRODUCT-123") }

  subject(:html) { described_class.new(product:).render_in(view_context) }

  it "renders dialog" do
    expect(page).to have_element(:dialog, id: "care-label-dialog", data: { controller: "dialog" }, visible: false)
    expect(page).to have_element(:p, text: "Denim Jacket (PRODUCT-123)", visible: false)
    expect(page).to have_button("Cancel", visible: false)
    expect(page).to have_element(:button, text: "Cancel", data: { action: "dialog#close" }, visible: false)
    expect(page).to have_link(
      "Download PDF", href: collection_product_care_label_path(product.collection, product), visible: false
    )
    expect(page).to have_element(:a, text: "Download PDF", data: { turbo: "false" }, visible: false)
  end
end
