# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Button::Menu do
  context "with items" do
    subject(:html) do
      described_class.new(title: "New", icon: "plus").render_in(view_context) do |menu|
        menu.item("Fabric", "/foo")
        menu.item("Trim", "/bar")
      end
    end

    it "renders summary with title and icons" do
      expect(page).to have_selector("details summary", text: "New")
      expect(page).to have_selector("details summary svg", count: 2)
      expect(page).to have_element(:details, data: { controller: "details" })
      expect(page).to have_element(:details, data: { action: /click@window->details#closeOnOutsideClick/ })
      expect(page).to have_element(:details, data: { action: /keydown\.esc@window->details#close/ })
    end

    it "renders link per item" do
      expect(page).to have_selector("details a", count: 2, visible: false)
      expect(page).to have_link("Fabric", href: "/foo", visible: false)
      expect(page).to have_link("Trim", href: "/bar", visible: false)
    end
  end

  context "without icon" do
    subject(:html) do
      described_class.new(title: "New").render_in(view_context) do |menu|
        menu.item("Fabric", "/foo")
      end
    end

    it "renders only chevron icon" do
      expect(page).to have_selector("details summary", text: "New")
      expect(page).to have_selector("details summary svg", count: 1)
    end
  end

  context "without chevron" do
    subject(:html) do
      described_class.new(icon: "ellipsis", chevron: false).render_in(view_context) do |menu|
        menu.item("Fabric", "/foo")
      end
    end

    it "renders only icon" do
      expect(page).to have_selector("details summary svg", count: 1)
    end
  end
end
