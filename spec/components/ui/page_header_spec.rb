# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::PageHeader do
  context "with back link and actions" do
    subject(:html) do
      described_class.new(title: "Materials", back_path: "/dashboard", back_title: "Dashboard", class: "mt-4")
                     .render_in(view_context) { "Actions" }
    end

    it "renders title" do
      expect(page).to have_selector("header h1", text: "Materials")
    end

    it "renders back link" do
      expect(page).to have_link("Dashboard", href: "/dashboard")
    end

    it "renders actions" do
      expect(page).to have_selector("header div", text: "Actions")
    end
  end

  context "without back link and actions" do
    subject(:html) { described_class.new(title: "Materials").render_in(view_context) }

    it "renders title only" do
      expect(page).to have_selector("header h1", text: "Materials")
      expect(page).to have_no_link
      expect(page).to have_no_selector("header div div")
    end
  end
end
