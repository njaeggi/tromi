# frozen_string_literal: true

require "rails_helper"

RSpec.describe "keypad controller", type: :system do
  before do
    render_component do
      Components::Ui::Keypad(
        model: Material::QuantityLog.new,
        path: "/component_harness",
        attribute: :quantity,
        label: "Amount",
        unit: "m",
        submit: "Save"
      )
    end
  end

  it "enters digits" do
    click_on "1"
    click_on "6"
    click_on "2"
    click_on "2"

    expect(page).to have_text("1622")

    find(:element, :button, "data-action": "keypad#delete").click
    find(:element, :button, "data-action": "keypad#delete").click

    expect(page).to have_text("16")
  end

  it "replaces leading zero" do
    click_on "0"
    click_on "5"

    expect(page).to have_text("5")
  end

  it "is not possible to enter multiple decimal points" do
    click_on "."
    click_on "5"
    click_on "."

    expect(page).to have_text("0.5")
  end

  it "is not possible to enter more than 2 decimals" do
    click_on "1"
    click_on "."
    click_on "6"
    click_on "2"
    click_on "2"

    expect(page).to have_text("1.62")
  end

  it "is not possible to enter more than 6 digits" do
    7.times { click_on "1" }

    expect(page).to have_text("111111")
  end
end
