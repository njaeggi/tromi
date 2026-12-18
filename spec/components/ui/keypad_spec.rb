# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Keypad do
  subject(:html) do
    described_class.new(
      model: Material::QuantityLog.new,
      path: "/deduct",
      attribute: :quantity,
      label: "Amount",
      unit: "m",
      submit: "Deduct"
    ).render_in(view_context)
  end

  it "renders form" do
    expect(page).to have_text("Amount")
    expect(page).to have_text("0m")
    expect(page).to have_button("1")
    expect(page).to have_button("2")
    expect(page).to have_button("3")
    expect(page).to have_button("4")
    expect(page).to have_button("5")
    expect(page).to have_button("6")
    expect(page).to have_button("7")
    expect(page).to have_button("8")
    expect(page).to have_button("9")
    expect(page).to have_button(".")
    expect(page).to have_button("0")
    expect(page).to have_element(:button, data: { action: "keypad#delete" })
    expect(page).to have_button("Deduct", disabled: true)
  end
end
