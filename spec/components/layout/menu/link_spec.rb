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
      expect(html).to include "bg-surface"
      expect(page).to have_selector("a[data-turbo-frame=\"main_content\"]")
    end
  end

  context "inactive" do
    let(:active) { false }

    it "does not have active styling" do
      expect(html).not_to include "bg-surface"
    end
  end
end
