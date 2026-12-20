# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Layout::Menu::LeftNav do
  subject(:html) { described_class.new.render_in(view_context) }

  it "renders link for each menu item" do
    expect(page).to have_element(:nav, data: { controller: "menu" })

    expect(page).to have_link("Dashboard", href: "/")
    expect(page).to have_link("Materials", href: "/materials")
    expect(page).to have_link("Collections", href: "/collections")
    expect(page).to have_link("Transactions", href: "/quantity_logs")
    expect(page).to have_link("Users", href: "/users")
    expect(page).to have_link("Settings", href: "/settings/edit")
  end

  it "renders version with link to changelog" do
    expect(page).to have_link(
      "Version Development", href: "https://github.com/njaeggi/tromi/blob/main/CHANGELOG.md"
    )
  end

  it "marks link for current page as active" do
    expect(page.find_link("Dashboard")[:"aria-current"]).to eq("page")
    expect(page.find_link("Materials")[:"aria-current"]).to be_nil
  end

  it "marks parent link active on nested page" do
    view_context.request.path = "/materials/1/edit"

    expect(page.find_link("Materials")[:"aria-current"]).to eq("page")
    expect(page.find_link("Dashboard")[:"aria-current"]).to be_nil
  end
end
