# frozen_string_literal: true

require "rails_helper"

RSpec.describe "current controller", type: :system do
  before do
    item_data = { turbo_frame: "details", turbo_action: "advance", current_target: "item", action: "current#select" }

    render_component do
      nav(data: { controller: "current" }) do
        a(href: "/component_harness/first", aria: { current: "true" }, data: item_data) { "First" }
        a(href: "/component_harness/second", data: item_data) { "Second" }
      end

      turbo_frame_tag("details") { p { "Details" } }
    end
  end

  it "marks clicked item as current after frame navigation" do
    click_on "Second"

    expect(page).to have_current_path("/component_harness/second")
    expect(page).to have_element(:a, aria: { current: "true" }, text: "Second")
    expect(page).to have_no_element(:a, aria: { current: true }, text: "First")
  end
end
