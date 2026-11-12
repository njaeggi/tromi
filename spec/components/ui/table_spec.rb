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

    it "renders table in frame" do
      expect(page).to have_element("turbo-frame", id: "table_frame", target: "main_content")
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

    it "does not render pagination" do
      expect(page).to have_no_text("Showing")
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

  context "with pagination" do
    subject(:html) do
      described_class.new(
        [fabric], pagination: build_pagy(count: 2, page: 1, limit: 1)
      ).render_in(view_context) { |table| table.column("Material") { it.name } }
    end

    it "renders pagination below table" do
      expect(page).to have_text("Showing 1–1 of 2")
      expect(page).to have_link("2", href: "/?page=2")
    end
  end

  context "with order" do
    subject(:html) do
      described_class.new([fabric], current_order:).render_in(view_context) do |table|
        table.column("Material", order_key: :material) { it.name }
        table.column("Width") { it.width }
      end
    end

    let(:current_order) { Orderable::CurrentOrder.new(key: :material, direction: "asc") }

    it "renders order links in header" do
      expect(page).to have_link("Material", href: "/materials?order=material&order_direction=desc")
      expect(page).to have_element(:a, text: "Material", data: { turbo_frame: "table_frame", turbo_action: "advance" })
    end

    it "renders header without order as text" do
      expect(page).to have_selector("thead th", exact_text: "Width")
      expect(page).to have_no_link("Width")
    end
  end

  context "with filters" do
    subject(:html) do
      described_class.new([fabric], current_filters: { type: "Material::Fabric" }).render_in(view_context) do |table|
        table.filters { |filters| filters.pills(:type, [["Fabric", "Material::Fabric"]]) }
        table.column("Material") { it.name }
      end
    end

    it "renders filters" do
      expect(page.find("turbo-frame#table_frame > div:first-child")).to have_link("Fabric")
      expect(page).to have_element(:a, text: "Fabric", aria: { current: "true" })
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
