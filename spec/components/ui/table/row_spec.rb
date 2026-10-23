# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Table::Row do
  def render_rows(&)
    Components::Ui::Table.new([build(:fabric)]).render_in(view_context) { |_record, table| yield(table) }
  end

  describe "#cell" do
    context "without href" do
      subject(:html) { render_rows { |table| table.row { |row| row.cell { "Denim" } } } }

      it "renders cell" do
        expect(page).to have_selector("tbody tr td", text: "Denim")
        expect(page).to have_no_link
      end
    end

    context "with href" do
      subject(:html) do
        render_rows do |table|
          table.row(href: "/materials/1") do |row|
            row.cell { "Denim" }
            row.cell { "12" }
          end
        end
      end

      it "links every cell" do
        expect(page).to have_link("Denim", href: "/materials/1")
        expect(page).to have_link("12", href: "/materials/1")
      end
    end
  end

  describe "#group_cell" do
    subject(:html) { render_rows { |table| table.row { |row| row.group_cell { "Delete" } } } }

    it "renders items" do
      expect(page).to have_selector("tbody tr td div", text: "Delete")
      expect(page).to have_no_link
    end
  end
end
