# frozen_string_literal: true

require "rails_helper"

RSpec.describe "details controller", type: :system do
  before do
    render_component do
      Components::Ui::Dropdown(title: "Menu") { it.link_item("First", "#") }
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

  describe "dialog item" do
    before do
      render_component do
        Components::Ui::Dropdown(title: "Menu") do |menu|
          menu.dialog_item("Click to open some dialog", "some-dialog")
        end
        Components::Ui::Dialog(title: "Some dialog", id: "some-dialog")
      end

      find("summary", text: "Menu").click
    end

    it "opens dialog and closes menu" do
      click_on "Click to open some dialog"

      expect(page).to have_selector("dialog h2", text: "Some dialog")
      expect(page).to have_no_button("Click to open some dialog")
    end
  end
end
