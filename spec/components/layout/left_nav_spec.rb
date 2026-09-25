# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Layout::LeftNav do
  subject(:html) { described_class.new.render_in(view_context) }

  it "renders link for each menu item" do
    expect(page).to have_link("Dashboard", href: "/")
    expect(page).to have_link("Materials", href: "/materials")
  end

  it "marks link for current page as active" do
    expect(page.find_link("Dashboard")[:class]).to include("bg-primary/[0.07]")
    expect(page.find_link("Materials")[:class]).not_to include("bg-primary/[0.07]")
  end
end
