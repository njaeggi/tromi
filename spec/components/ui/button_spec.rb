# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Button do
  context "with method" do
    subject(:html) do
      described_class.new(title: "Button", href: "/foo", method: :delete).render_in(view_context)
    end

    it "renders button inside form" do
      expect(page).to have_element(:form, action: "/foo")
      expect(page).to have_element(:input, name: "_method", value: "delete", visible: false)
      expect(page).to have_button("Button")
    end
  end

  context "with href" do
    subject(:html) { described_class.new(title: "Button", href: "/foo").render_in(view_context) }

    it "renders link" do
      expect(page).to have_link("Button", href: "/foo")
      expect(page).to have_no_button
    end
  end

  context "with type" do
    subject(:html) { described_class.new(title: "Button", type: "submit").render_in(view_context) }

    it "renders button with type" do
      expect(page).to have_button("Button", type: "submit")
    end
  end

  context "without title" do
    subject(:html) { described_class.new(icon: "pencil").render_in(view_context) }

    it "does not have title" do
      expect(page).to have_button(exact_text: "")
    end
  end

  context "without icon" do
    subject(:html) { described_class.new(title: "Add").render_in(view_context) }

    it "does not have icon" do
      expect(page).to have_no_selector("svg")
    end
  end
end
