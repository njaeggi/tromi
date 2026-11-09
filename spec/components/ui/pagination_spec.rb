# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Pagination do
  let(:params) { {} }
  let(:pagy) { build_pagy(path: "/collections", params:, count: 5, page: current_page, limit: 2) }
  let(:current_page) { 2 }
  subject(:html) { described_class.new(pagy, turbo_frame: "frame").render_in(view_context) }

  it "renders summary" do
    expect(page).to have_text("Showing 3–4 of 5")
  end

  it "renders page links" do
    expect(page.find("li:first-child")).to have_link(href: "/collections?page=1")
    expect(page).to have_link("1", href: "/collections?page=1")
    expect(page).to have_element(:a, text: "1", data: { turbo_frame: "frame", turbo_action: "advance" })
    expect(page).to have_link("3", href: "/collections?page=3")
    expect(page).to have_element(:a, text: "3", data: { turbo_frame: "frame", turbo_action: "advance" })
    expect(page.find("li:last-child")).to have_link(href: "/collections?page=3")
  end

  it "marks current page" do
    expect(page).to have_element(:a, text: "2", aria: { current: "page" })
    expect(page).to have_no_element(:a, text: "1", aria: { current: true })
  end

  context "on first page" do
    let(:current_page) { 1 }

    it "does not render previous link" do
      expect(page.find("li:first-child")).to have_link("1")
      expect(page).to have_selector("li svg", count: 1)
    end
  end

  context "on last page" do
    let(:current_page) { 3 }

    it "does not render next link" do
      expect(page.find("li:last-child")).to have_link("3")
      expect(page).to have_selector("li svg", count: 1)
    end
  end

  context "with many pages" do
    let(:pagy) { build_pagy(count: 100, page: 5, limit: 10) }

    it "renders gaps around current page" do
      expect(page).to have_selector("li", exact_text: "…", count: 2)
      expect(page).to have_link("1")
      expect(page).to have_link("4")
      expect(page).to have_link("6")
      expect(page).to have_link("10")
      expect(page).to have_no_link("3")
    end
  end

  context "with single page" do
    let(:pagy) { build_pagy(count: 5, page: 1, limit: 25) }

    it "does not render page selector" do
      expect(page).to have_text("Showing 1–5 of 5")
      expect(page).to have_no_element(:nav)
    end
  end
end
