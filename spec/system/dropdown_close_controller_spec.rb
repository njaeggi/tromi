# frozen_string_literal: true

require "rails_helper"

RSpec.describe "dropdown close controller", type: :system do
  before do
    render_component do
      render Components::Ui::Button::Dropdown.new(title: "Menu") { it.item("First", "#") }
      p { "Outside" }
    end

    find("summary", text: "Menu").click
  end

  it "opens menu" do
    expect(page).to have_link("First")
  end

  it "closes on outside click" do
    find("p", text: "Outside").click

    expect(page).to have_no_link("First")
  end

  it "closes on escape" do
    find("body").send_keys(:escape)

    expect(page).to have_no_link("First")
  end
end
