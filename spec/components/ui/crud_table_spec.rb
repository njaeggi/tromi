# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::CrudTable do
  let(:fabric) { create(:fabric) }
  let(:trim) { create(:trim) }

  context "with records" do
    subject(:html) do
      described_class.new(
        [fabric, trim],
        table_headers: ["views.materials.index.table.material"]
      ).render_in(view_context) do |record, table|
        table.cell { record.name }
      end
    end

    it "renders header cell for each table header" do
      expect(page).to have_selector("thead th", text: "Material")
    end

    it "does not render action header by default" do
      expect(page).to have_no_selector("thead th", text: "Actions")
    end

    it "renders a row per record" do
      expect(page).to have_selector("td", count: 2)
      expect(page).to have_selector("tbody tr td", text: "Black Washed Denim")
      expect(page).to have_selector("tbody tr td", text: "Corozo Button")
    end

    it "does not render no record message" do
      expect(page).to have_no_text("No entries found")
    end
  end

  context "without records" do
    subject(:html) do
      described_class.new(
        [],
        table_headers: ["views.materials.index.table.material"]
      ).render_in(view_context) do |record, table|
        table.cell { record.name }
      end
    end

    it "renders no record message" do
      expect(page).to have_selector("tbody tr td", text: "No entries found")
    end
  end

  describe "#link_cell" do
    subject(:html) do
      described_class.new(
        [fabric],
        table_headers: ["views.materials.index.table.material"]
      ).render_in(view_context) do |record, table|
        table.link_cell("/materials") { record.name }
      end
    end

    it "renders link stretched over row" do
      expect(page).to have_selector("tbody tr.relative td a.after\\:absolute", text: "Black Washed Denim")
      expect(page).to have_link("Black Washed Denim", href: "/materials")
    end
  end

  context "action header and cell" do
    subject(:html) do
      described_class.new(
        [fabric, trim],
        table_headers: ["views.materials.index.table.material"],
        action_header: true
      ).render_in(view_context) do |record, table|
        table.cell { record.name }
        table.actions_cell { "Delete" }
      end
    end

    it "renders actions header aligned to right" do
      expect(page).to have_selector("thead th", text: "Actions", class: "text-right")
    end
  end
end
