# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Layout::Menu::Mobile do
  subject(:html) { described_class.new.render_in(view_context) }

  it "renders toggle" do
    expect(page).to have_selector("summary")
  end

  it "renders link for each menu item" do
    expect(page).to have_link("Dashboard", href: "/", visible: false)
    expect(page).to have_link("Materials", href: "/materials", visible: false)
    expect(page).to have_link("Products", href: "/products", visible: false)
    expect(page).to have_link("Settings", href: "/settings/edit", visible: false)
  end

  it "marks link for current page as active" do
    expect(page.find_link("Dashboard", visible: false)[:class]).to include("bg-surface")
    expect(page.find_link("Materials", visible: false)[:class]).not_to include("bg-surface")
  end
end
