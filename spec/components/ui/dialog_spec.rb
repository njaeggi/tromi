# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Dialog do
  context "with subtitle" do
    subject(:html) do
      described_class.new(title: "Some title", subtitle: "Some subtitle").render_in(view_context) do |dialog|
        dialog.body { "Dialog body" }
        dialog.footer { "Dialog footer" }
      end
    end

    it "renders dialog" do
      expect(page).to have_element(:dialog, data: { controller: "dialog" }, visible: false)
      expect(page).to have_selector("dialog h2", text: "Some title", visible: false)
      expect(page).to have_selector("dialog p", text: "Some subtitle", visible: false)
      expect(page).to have_element(:button, data: { action: "dialog#close" }, visible: false)
      expect(page).to have_selector("dialog div.p-4", exact_text: "Dialog body", visible: false)
      expect(page).to have_selector("dialog footer", exact_text: "Dialog footer", visible: false)
    end
  end

  context "without subtitle" do
    subject(:html) { described_class.new(title: "Edit material").render_in(view_context) }

    it "does not render subtitle" do
      expect(page).to have_no_selector("dialog p", visible: false)
    end
  end
end
