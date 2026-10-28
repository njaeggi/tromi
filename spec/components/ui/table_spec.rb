# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Table do
  let(:fabric) { build(:fabric) }
  let(:trim) { build(:trim) }

  context "with records" do
    subject(:html) do
      described_class.new([fabric, trim]).render_in(view_context) do |table|
        table.column("Material") { it.name }
        table.column("Unit") { it.quantity_unit }
      end
    end

    it "renders header cell per column" do
      expect(page).to have_selector("thead th", count: 2)
      expect(page).to have_selector("thead th", exact_text: "Material")
      expect(page).to have_selector("thead th", exact_text: "Unit")
    end

    it "renders row per record with cell per column" do
      expect(page).to have_selector("tbody tr", count: 2)
      expect(page).to have_selector("tbody tr td", count: 4)
      expect(page).to have_selector("tbody tr td", exact_text: "Black Washed Denim")
      expect(page).to have_selector("tbody tr td", exact_text: "Brass Zipper")
      expect(page).to have_no_link
    end

    it "does not render no record message" do
      expect(page).to have_no_text("No entries found")
    end
  end

  context "without records" do
    subject(:html) do
      described_class.new([]).render_in(view_context) do |table|
        table.column("Material") { it.name }
        table.column("Unit") { it.quantity_unit }
      end
    end

    it "renders no record message across all columns" do
      expect(page).to have_element(:td, colspan: "2", text: "No entries found")
    end
  end

  context "without header" do
    subject(:html) do
      described_class.new([fabric]).render_in(view_context) do |table|
        table.column("Material") { it.name }
        table.column(class: "w-px") { "Chevron" }
      end
    end

    it "renders empty header cell" do
      expect(page).to have_selector("thead th", count: 2)
      expect(page).to have_selector("thead th.w-px", exact_text: "")
    end
  end

  context "with href" do
    subject(:html) do
      described_class.new([fabric], href: ->(_material) { materials_path }).render_in(view_context) do |table|
        table.column("Material") { it.name }
        table.column("Unit") { it.quantity_unit }
        table.actions { "Delete" }
      end
    end

    it "links every cell to record" do
      expect(page).to have_link("Black Washed Denim", href: "/materials")
      expect(page).to have_link("m", href: "/materials")
    end
  end
end
