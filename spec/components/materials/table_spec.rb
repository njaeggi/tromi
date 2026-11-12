# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Materials::Table do
  let(:fabric) { create(:fabric, quantity: 127.50000) }
  let(:current_order) { Orderable::CurrentOrder.new(key: :name, direction: "asc") }
  subject(:html) { described_class.new(materials: [fabric], current_order:).render_in(view_context) }

  it "renders table headers" do
    expect(page).to have_link("Material / SKU", href: "/materials?order=name&order_direction=desc")
    expect(page).to have_link("Quantity", href: "/materials?order=quantity&order_direction=asc")
    expect(page).to have_link("Cost / Unit", href: "/materials?order=unit_cost&order_direction=asc")
  end

  it "renders type filter" do
    expect(page).to have_link("All", href: "/materials")
    expect(page).to have_link("Fabric", href: "/materials?type=Material%3A%3AFabric")
    expect(page).to have_link("Button", href: "/materials?type=Material%3A%3AButton")
    expect(page).to have_link("Ribbon", href: "/materials?type=Material%3A%3ARibbon")
    expect(page).to have_link("Trim", href: "/materials?type=Material%3A%3ATrim")
  end

  it "renders records" do
    expect(page).to have_link("Black Washed Denim", href: material_path(fabric))
    expect(page).to have_selector("td", exact_text: "127.5 m")
    expect(page).to have_selector("td", exact_text: "CHF 10.50 /m")
  end

  it "renders actions" do
    expect(page).to have_element(:a, href: material_qr_code_path(fabric), data: { turbo: "false" })
    expect(page).to have_link(href: edit_material_path(fabric))
    expect(page).to have_element(:form, method: "post", action: material_path(fabric), visible: false)
    expect(page).to have_button("Delete…", visible: false)
  end
end
