# frozen_string_literal: true

require "rails_helper"

RSpec.describe "menu controller", type: :system do
  before do
    render_component do
      nav(data: { controller: "menu", action: Components::Layout::Menu::CONTROLLER_ACTIONS }) do
        render Components::Layout::Menu::Link.new(title: "Dashboard", href: "/component_harness/dashboard",
                                                  icon: "layout-dashboard")
        render Components::Layout::Menu::Link.new(title: "Materials", href: "/component_harness/materials",
                                                  icon: "boxes")
      end

      turbo_frame_tag("main_content", data: { turbo_action: "advance" }) do
        a(href: "/component_harness/materials/1/edit") { "Edit material" }
      end
    end
  end

  it "marks link active after frame navigation" do
    click_on "Materials"

    expect(page).to have_element(:a, aria: { current: "page" }, text: "Materials")
    expect(page).to have_no_element(:a, aria: { current: "page" }, text: "Dashboard")
  end

  it "marks parent link active on nested page" do
    click_on "Edit material"

    expect(page).to have_element(:a, aria: { current: "page" }, text: "Materials")
  end

  it "restores active link on back navigation" do
    click_on "Materials"
    expect(page).to have_element(:a, aria: { current: "page" }, text: "Materials")
    click_on "Dashboard"
    expect(page).to have_element(:a, aria: { current: "page" }, text: "Dashboard")

    page.go_back

    expect(page).to have_element(:a, aria: { current: "page" }, text: "Materials")
    expect(page).to have_no_element(:a, aria: { current: "page" }, text: "Dashboard")
  end
end
