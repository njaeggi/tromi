# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Dropdown do
  context "with items" do
    subject(:html) do
      described_class.new(title: "New", icon: "plus").render_in(view_context) do |menu|
        menu.link_item("Fabric", "/foo")
        menu.link_item("Trim", "/bar")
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
        menu.link_item("Fabric", "/foo")
      end
    end

    it "renders only chevron icon" do
      expect(page).to have_selector("details summary", text: "New")
      expect(page).to have_selector("details summary svg", count: 1)
    end
  end

  context "with dialog item" do
    subject(:html) do
      described_class.new(title: "Export").render_in(view_context) do |menu|
        menu.dialog_item("Care label", "care-label-dialog")
      end
    end

    it "renders button opening dialog" do
      expect(page).to have_element(:button,
                                   text: "Care label",
                                   commandfor: "care-label-dialog",
                                   command: "show-modal",
                                   data: { action: "details#close" },
                                   visible: false)
    end
  end

  context "with button item" do
    subject(:html) do
      described_class.new(title: "More").render_in(view_context) do |menu|
        menu.button_item("Activate", "/users/1/activation", icon: "user-check")
      end
    end

    it "renders button in form" do
      expect(page).to have_element(:form, action: "/users/1/activation", visible: false)
      expect(page).to have_button("Activate", visible: false)
    end
  end

  context "with destroy item" do
    subject(:html) do
      described_class.new(title: "More").render_in(view_context) do |menu|
        menu.destroy_item("/materials/1")
      end
    end

    it "renders destroy button with confirmation" do
      expect(page).to have_element(:form, action: "/materials/1", visible: false)
      expect(page).to have_element(:button, text: "Delete…", data: { turbo_confirm: true }, visible: false)
    end
  end

  context "without chevron" do
    subject(:html) do
      described_class.new(icon: "ellipsis", chevron: false).render_in(view_context) do |menu|
        menu.link_item("Fabric", "/foo")
      end
    end

    it "renders only icon" do
      expect(page).to have_selector("details summary svg", count: 1)
    end
  end
end
