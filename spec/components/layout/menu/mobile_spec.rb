# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Layout::Menu::Mobile do
  subject(:html) { described_class.new.render_in(view_context) }

  it "renders toggle" do
    expect(page).to have_selector("summary")
  end

  it "renders link for each menu item" do
    expect(page).to have_element(:nav, data: { controller: "menu" }, visible: false)

    expect(page).to have_link("Dashboard", href: "/", visible: false)
    expect(page).to have_link("Materials", href: "/materials", visible: false)
    expect(page).to have_link("Collections", href: "/collections", visible: false)
    expect(page).to have_link("Transactions", href: "/quantity_logs", visible: false)
    expect(page).to have_link("Users", href: "/users", visible: false)
    expect(page).to have_link("Settings", href: "/settings/edit", visible: false)
  end

  it "renders version with link to changelog" do
    expect(page).to have_link(
      "Version Development", href: "https://github.com/njaeggi/tromi/blob/main/CHANGELOG.md", visible: false
    )
  end

  it "marks link for current page as active" do
    expect(page.find_link("Dashboard", visible: false)[:"aria-current"]).to eq("page")
    expect(page.find_link("Materials", visible: false)[:"aria-current"]).to be_nil
  end

  it "marks parent link active on nested page" do
    view_context.request.path = "/materials/1/edit"

    expect(page.find_link("Materials", visible: false)[:"aria-current"]).to eq("page")
    expect(page.find_link("Dashboard", visible: false)[:"aria-current"]).to be_nil
  end
end
