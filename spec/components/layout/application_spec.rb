# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Layout::Application do
  subject(:html) { component.render_in(view_context) { "content" } }

  let(:component) { described_class.new }

  it "renders html with locale and head" do
    expect(html).to start_with("<!doctype html>")
    expect(page).to have_selector("html[lang=\"en\"]")
    expect(page).to have_title("Tromi")
    expect(page).to have_selector("link[rel=\"stylesheet\"][data-turbo-track=\"reload\"]", visible: false)
    expect(page).to have_selector("script[type=\"importmap\"]", visible: false)
    expect(page).to have_no_selector("meta[name=\"turbo-visit-control\"]", visible: false)
  end

  it "renders content without navigation" do
    expect(page).to have_selector("main.px-6", text: "content")
    expect(page).to have_no_selector("header")
  end

  it "renders content with navigation when authenticated" do
    allow(view_context).to receive(:authenticated?).and_return(true)

    expect(page).to have_selector("header")
    expect(page).to have_selector("nav")
    expect(page).to have_selector("main div", text: "content")
  end

  describe "minimal" do
    let(:component) { described_class.new(minimal: true) }

    it "renders content without navigation when authenticated" do
      allow(view_context).to receive(:authenticated?).and_return(true)

      expect(page).to have_selector("main.px-4", text: "content")
      expect(page).to have_no_selector("header")
    end
  end
end
