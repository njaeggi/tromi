# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Products::CareLabelDialog do
  let(:product) { create(:product, sku: "PRODUCT-123") }

  subject(:html) { described_class.new(product:).render_in(view_context) }

  it "renders dialog" do
    expect(page).to have_element(:dialog, id: "care-label-dialog", data: { controller: "dialog" }, visible: false)
    expect(page).to have_element(:p, text: "Denim Jacket (PRODUCT-123)", visible: false)
    expect(page).to have_element(:button, text: "Cancel", data: { action: "dialog#close" }, visible: false)
  end

  it "renders size form" do
    expect(page).to have_element(:form, id: "care-label-form",
                                        action: collection_product_care_label_path(product.collection, product),
                                        method: "get",
                                        data: { turbo: "false" },
                                        visible: false)

    expect(page).to have_element(:legend, text: "Size", visible: false)
    expect(page).to have_element(:input, name: "size", count: 7, visible: false)
    expect(page).to have_field("XXS", type: "radio", with: "XXS", visible: false, checked: true)
    expect(page).to have_field("XS", type: "radio", with: "XS", visible: false)
    expect(page).to have_field("S", type: "radio", with: "S", visible: false)
    expect(page).to have_field("M", type: "radio", with: "M", visible: false)
    expect(page).to have_field("L", type: "radio", with: "L", visible: false)
    expect(page).to have_field("XL", type: "radio", with: "XL", visible: false)
    expect(page).to have_field("XXL", type: "radio", with: "XXL", visible: false)

    expect(page).to have_element(:legend, text: "Print orientation", visible: false)
    expect(page).to have_element(:input, name: "orientation", count: 4, visible: false)
    expect(page).to have_field("Top / Top", type: "radio", with: "normal_normal", visible: false)
    expect(page).to have_field("Top / Bottom", type: "radio", with: "normal_flipped", visible: false, checked: true)
    expect(page).to have_field("Bottom / Top", type: "radio", with: "flipped_normal", visible: false)
    expect(page).to have_field("Bottom / Bottom", type: "radio", with: "flipped_flipped", visible: false)

    expect(page).to have_element(:button, text: "Download PDF",
                                          type: "submit", form: "care-label-form",
                                          visible: false)
  end
end
