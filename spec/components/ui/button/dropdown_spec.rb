# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Button::Dropdown do
  context "with items" do
    subject(:html) do
      described_class.new(title: "New", icon: "plus").render_in(view_context) do |dropdown|
        dropdown.item("Fabric", "/foo")
        dropdown.item("Trim", "/bar")
      end
    end

    it "renders summary with title and icons" do
      expect(page).to have_selector("details summary", text: "New")
      expect(page).to have_selector("details summary svg", count: 2)
    end

    it "connects dropdown close stimulus controller" do
      expect(page).to have_selector("details[data-controller=\"dropdown-close\"]")
      expect(page).to have_selector("details[data-action*=\"click@window->dropdown-close#closeOnOutsideClick\"]")
      expect(page).to have_selector("details[data-action*=\"keydown.esc@window->dropdown-close#close\"]")
    end

    it "renders link per item" do
      expect(page).to have_selector("details a", count: 2, visible: false)
      expect(page).to have_link("Fabric", href: "/foo", visible: false)
      expect(page).to have_link("Trim", href: "/bar", visible: false)
    end
  end

  context "without icon" do
    subject(:html) do
      described_class.new(title: "New").render_in(view_context) do |dropdown|
        dropdown.item("Fabric", "/foo")
      end
    end

    it "renders only the chevron icon" do
      expect(page).to have_selector("details summary", text: "New")
      expect(page).to have_selector("details summary svg", count: 1)
    end
  end
end
