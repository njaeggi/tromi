# frozen_string_literal: true

require "rails_helper"

RSpec.describe "dialog controller", type: :system do
  before do
    render_component do
      button(type: "button", commandfor: "dialog-id", command: "show-modal") { "Open" }

      Components::Ui::Dialog(title: "Some titel", id: "dialog-id") do |dialog|
        dialog.body { "Dialog body" }
      end
    end

    click_on "Open"
  end

  it "opens on command" do
    expect(page).to have_selector("dialog", text: "Dialog body")
  end

  it "closes on close button" do
    find_all(:element, :button).last.click

    expect(page).to have_no_selector("dialog")
  end

  it "closes on backdrop click" do
    page.driver.browser.action.move_to_location(5, 5).click.perform

    expect(page).to have_no_selector("dialog")
  end
end
