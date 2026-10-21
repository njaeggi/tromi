# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Layout::Menu::Link do
  subject(:html) do
    described_class.new(title: "Dashboard", href: "/", icon: "layout-dashboard", active: active).render_in(view_context)
  end

  context "active" do
    let(:active) { true }

    it "renders the link with the title and icon" do
      expect(html).to match(%r{<a href="/"[^>]*>.*<svg.*</a>}m)
      expect(html).to include "Dashboard"
      expect(page).to have_element(:a, aria: { current: "page" }, data: { menu_target: "link" })
      expect(page).to have_element(:a, data: { turbo_frame: "main_content" })
    end
  end

  context "inactive" do
    let(:active) { false }

    it "does not mark link as current page" do
      expect(page).to have_no_element(:a, aria: { current: true })
    end
  end
end
