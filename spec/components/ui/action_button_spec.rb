# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::ActionButton do
  context "with text only" do
    subject(:html) { described_class.new("/foo", title: "Some Button Text").render_in(view_context) }

    it "renders with text" do
      expect(page).to have_selector("form[action=\"/foo\"]")
      expect(page).to have_button("Some Button Text")
    end
  end

  context "with icon only" do
    subject(:html) { described_class.new("/foo", icon: "trash-2").render_in(view_context) }

    it "renders with icon without text" do
      expect(page).to have_selector("form[action=\"/foo\"] button svg")
      expect(page).to have_button("", exact_text: true)
    end
  end

  context "with icon and text" do
    subject(:html) { described_class.new("/foo", icon: "trash-2", title: "Delete").render_in(view_context) }

    it "renders with icon and text" do
      expect(page).to have_selector("form[action=\"/foo\"] button svg")
      expect(page).to have_button("Delete")
    end
  end
end
