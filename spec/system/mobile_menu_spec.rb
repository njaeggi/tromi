# frozen_string_literal: true

require "rails_helper"

RSpec.describe "mobile menu", type: :system do
  before do
    page.current_window.resize_to(390, 844)

    render_component do
      header(class: "relative") { render Components::Layout::Menu::Mobile.new }
      p(class: "mt-96") { "Outside" }
    end

    find("summary").click
  end

  after do
    page.current_window.resize_to(1400, 900)
  end

  it "opens menu" do
    expect(page).to have_link("Materials")
  end

  it "closes on outside click" do
    find("p", text: "Outside").click

    expect(page).to have_no_link("Materials")
  end

  it "closes on escape" do
    find("body").send_keys(:escape)

    expect(page).to have_no_link("Materials")
  end
end
