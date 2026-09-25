# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Layout::NavLink do
  subject(:html) do
    described_class.new(title: "Dashboard", href: "/", icon: "layout-dashboard", active: active).render_in(view_context)
  end

  context "active" do
    let(:active) { true }

    it "renders the link with the title and icon" do
      expect(html).to match(%r{<a href="/"[^>]*>.*<svg.*</a>}m)
      expect(html).to include "Dashboard"
      expect(html).to include "bg-primary/[0.07]"
    end
  end

  context "inactive" do
    let(:active) { false }

    it "does not have active styling" do
      expect(html).not_to include "bg-primary/[0.07]"
    end
  end
end
