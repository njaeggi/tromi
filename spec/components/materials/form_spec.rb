# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Materials::Form do
  subject(:html) do
    described_class.new(material:, path: materials_path).render_in(view_context)
  end

  def expect_sourcing_fields
    expect(page).to have_field("Manufacturer")
    expect(page).to have_field("Minimum order quantity", type: "number")
    expect(page).to have_field("Supplier")
    expect(page).to have_field("Supplier SKU")
    expect(page).to have_text("The supplier's article number for this material, used when ordering.")
    expect(page).to have_select("Country of origin", with_options: ["Portugal", "Switzerland"])
  end

  context "fabric" do
    let(:material) { build(:fabric) }

    it "renders fabric fields" do
      expect(page).to have_field("Name")
      expect(page).to have_field("SKU")
      expect(page).to have_field("Quantity")
      expect(page).to have_selector("div.input-field span", exact_text: "m")
      expect(page).to have_field("Unit cost")
      expect(page).to have_selector("div.input-field span", exact_text: "CHF")
      expect(page).to have_selector("div.input-field span", exact_text: "/m")
      expect(page).to have_field("Composition")
      expect(page).to have_field("Animal origin", type: "checkbox")
      expect(page).to have_text("Non-textile part of animal origin, e.g. leather. Marked on care labels.")
      expect(page).to have_field("Width")
      expect(page).to have_selector("div.input-field span", exact_text: "cm")
      expect(page).to have_field("Weight")
      expect(page).to have_selector("div.input-field span", exact_text: "g/m²")
      expect(page).to have_no_field("Size")
      expect_sourcing_fields
    end

    it "renders groups" do
      expect(page).to have_selector("section h2", text: "Details")
      expect(page).to have_selector("section h2", text: "Stock & cost")
      expect(page).to have_selector("section h2", text: "Specifications")
      expect(page).to have_selector("section h2", text: "Sourcing")
    end

    it "renders submit button" do
      expect(page).to have_button("Save")
    end
  end

  context "ribbon" do
    let(:material) { build(:ribbon) }

    it "renders ribbon fields" do
      expect(page).to have_field("Name")
      expect(page).to have_field("SKU")
      expect(page).to have_field("Quantity")
      expect(page).to have_selector("div.input-field span", exact_text: "m")
      expect(page).to have_field("Unit cost")
      expect(page).to have_selector("div.input-field span", exact_text: "CHF")
      expect(page).to have_selector("div.input-field span", exact_text: "/m")
      expect(page).to have_field("Composition")
      expect(page).to have_field("Animal origin", type: "checkbox")
      expect(page).to have_text("Non-textile part of animal origin, e.g. leather. Marked on care labels.")
      expect(page).to have_field("Width")
      expect(page).to have_selector("div.input-field span", exact_text: "mm")
      expect(page).to have_no_field("Weight")
      expect(page).to have_no_field("Size")
      expect_sourcing_fields
    end
  end

  context "button" do
    let(:material) { build(:button) }

    it "renders button fields" do
      expect(page).to have_field("Name")
      expect(page).to have_field("SKU")
      expect(page).to have_field("Quantity")
      expect(page).to have_selector("div.input-field span", exact_text: "pcs")
      expect(page).to have_field("Unit cost")
      expect(page).to have_selector("div.input-field span", exact_text: "CHF")
      expect(page).to have_selector("div.input-field span", exact_text: "/pcs")
      expect(page).to have_field("Composition")
      expect(page).to have_field("Animal origin", type: "checkbox")
      expect(page).to have_text("Non-textile part of animal origin, e.g. leather. Marked on care labels.")
      expect(page).to have_field("Size")
      expect(page).to have_selector("div.input-field span", exact_text: "L")
      expect(page).to have_no_field("Width")
      expect(page).to have_no_field("Weight")
      expect_sourcing_fields
    end
  end

  context "trim" do
    let(:material) { build(:trim) }

    it "renders trim fields" do
      expect(page).to have_field("Name")
      expect(page).to have_field("SKU")
      expect(page).to have_field("Quantity")
      expect(page).to have_selector("div.input-field span", exact_text: "pcs")
      expect(page).to have_field("Unit cost")
      expect(page).to have_selector("div.input-field span", exact_text: "CHF")
      expect(page).to have_selector("div.input-field span", exact_text: "/pcs")
      expect(page).to have_no_field("Composition")
      expect(page).to have_no_field("Animal origin")
      expect(page).to have_no_text("Non-textile part of animal origin, e.g. leather. Marked on care labels.")
      expect(page).to have_no_field("Weight")
      expect(page).to have_no_field("Width")
      expect(page).to have_no_field("Size")
      expect_sourcing_fields
    end

    it "does not render specifications group" do
      expect(page).to have_no_selector("section h2", text: "Specifications")
    end
  end

  context "persisted" do
    let(:material) { create(:trim) }

    it "disables unit cost" do
      expect(page).to have_field("Unit cost", disabled: true)
    end
  end
end
