# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Layout::Menu::LeftNav do
  subject(:html) { described_class.new.render_in(view_context) }

  it "renders link for each menu item" do
    expect(page).to have_link("Dashboard", href: "/")
    expect(page).to have_link("Materials", href: "/materials")
    expect(page).to have_link("Products", href: "/products")
    expect(page).to have_link("Settings", href: "/settings/edit")
  end

  it "marks link for current page as active" do
    expect(page.find_link("Dashboard")[:class]).to include("bg-surface")
    expect(page.find_link("Materials")[:class]).not_to include("bg-surface")
  end
end
