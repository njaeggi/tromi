# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Layout::Header do
  subject(:html) { described_class.new(**options).render_in(view_context) }

  let(:options) { {} }

  it "title link uses main content turbo frame" do
    expect(page).to have_element(:a, data: { turbo_frame: "main_content" }, text: "Tromi")
    expect(page.find_link("Tromi")).to have_element(:img, src: "/icon.svg")
  end

  it "renders sign out button" do
    expect(page).to have_button("Sign out")
    expect(page).to have_element(:form, action: "/session")
    expect(page).to have_element(:input, name: "_method", value: "delete", visible: false)
  end

  context "without navigation" do
    let(:options) { { render_navigation: false } }

    it "renders only title" do
      expect(page).to have_link("Tromi", href: root_path)
      expect(page).to have_no_button("Sign out")
      expect(page).to have_no_selector("nav")
    end
  end
end
