# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Table do
  let(:fabric) { create(:fabric) }
  let(:trim) { create(:trim) }

  context "with records" do
    subject(:html) do
      described_class.new(
        [fabric, trim],
        table_headers: ["views.materials.index.table.material"]
      ).render_in(view_context) do |record, table|
        table.row { |row| row.cell { record.name } }
      end
    end

    it "renders header cell for each table header" do
      expect(page).to have_selector("thead th", text: "Material")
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
        table.row { |row| row.cell { record.name } }
      end
    end

    it "renders no record message" do
      expect(page).to have_text("No entries found")
    end
  end

  context "with nil header" do
    subject(:html) do
      described_class.new(
        [fabric, trim],
        table_headers: ["views.materials.index.table.material", nil]
      ).render_in(view_context) do |record, table|
        table.row do |row|
          row.cell { record.name }
          row.group_cell { "Delete" }
        end
      end
    end

    it "renders empty header" do
      expect(page).to have_selector("thead th", count: 2)
      expect(page).to have_selector("thead th", exact_text: "")
    end
  end

  context "multiple rows" do
    subject(:html) do
      described_class.new([fabric]).render_in(view_context) do |_record, table|
        table.row { "First row" }
        table.row { "Second row" }
      end
    end

    it "renders multiple rows per record" do
      expect(page).to have_selector("tbody tr", count: 2)
    end
  end
end
