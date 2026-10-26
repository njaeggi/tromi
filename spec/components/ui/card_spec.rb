# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Card do
  context "with title and subtitle" do
    subject(:html) do
      described_class.new(title: "Stock", subtitle: "Current levels").render_in(view_context) do
        "Card body"
      end
    end

    it "renders title and subtitle" do
      expect(page).to have_selector("section h2", text: "Stock")
      expect(page).to have_selector("section p", text: "Current levels")
    end

    it "renders block content" do
      expect(page).to have_selector("section div.p-4", exact_text: "Card body")
    end
  end

  context "with footer" do
    subject(:html) do
      described_class.new(title: "Stock", footer: "Last updated today").render_in(view_context) { "Card body" }
    end

    it "renders footer" do
      expect(page).to have_selector("section footer", exact_text: "Last updated today")
    end
  end

  context "without subtitle" do
    subject(:html) do
      described_class.new(title: "Stock").render_in(view_context) { "Card body" }
    end

    it "renders title only" do
      expect(page).to have_selector("section h2", text: "Stock")
      expect(page).to have_no_selector("section p")
    end
  end
end
