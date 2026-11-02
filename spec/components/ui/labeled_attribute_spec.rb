# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::LabeledAttribute do
  context "with value" do
    subject(:html) { described_class.new(label: "Width", value: 150).render_in(view_context) }

    it "renders label and value" do
      expect(page).to have_selector("div.text-muted", exact_text: "Width")
      expect(page).to have_selector("div.text-primary", exact_text: "150")
    end
  end

  context "with block" do
    subject(:html) do
      described_class.new(label: "Some label", value: 150).render_in(view_context) { |value| "#{value} cm" }
    end

    it "renders formatted value" do
      expect(page).to have_selector("div.text-primary", exact_text: "150 cm")
    end
  end

  context "with true value" do
    subject(:html) { described_class.new(label: "Some label", value: true).render_in(view_context) }

    it "renders yes" do
      expect(page).to have_selector("div.text-primary", exact_text: "Yes")
    end
  end

  context "with false value" do
    subject(:html) { described_class.new(label: "Some label", value: false).render_in(view_context) }

    it "renders no" do
      expect(page).to have_selector("div.text-primary", exact_text: "No")
    end
  end

  context "with nil value" do
    subject(:html) do
      described_class.new(label: "Some label", value: nil).render_in(view_context) { |value| "#{value} cm" }
    end

    it "renders dash" do
      expect(page).to have_selector("div.text-primary", exact_text: "–")
    end
  end

  context "with empty string value" do
    subject(:html) do
      described_class.new(label: "Some label", value: "").render_in(view_context) { |value| "#{value} cm" }
    end

    it "renders dash" do
      expect(page).to have_selector("div.text-primary", exact_text: "–")
    end
  end
end
