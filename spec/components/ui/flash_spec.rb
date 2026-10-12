# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Flash do
  subject(:html) { described_class.new(**options).render_in(view_context) }

  context "with alert" do
    let(:options) { { alert: "Some alert" } }

    it "renders dismissible alert toast" do
      expect(page).to have_selector(
        "div[role=\"alert\"][data-controller=\"toast\"]", text: "Some alert"
      )
      expect(page).to have_selector("div[role=\"alert\"] button[data-action=\"toast#dismiss\"]")
    end
  end

  context "with notice" do
    let(:options) { { notice: "Some notice" } }

    it "renders dismissible notice toast" do
      expect(page).to have_selector(
        "div[role=\"status\"][data-controller=\"toast\"]", text: "Some notice"
      )
      expect(page).to have_selector("div[role=\"status\"] button")
    end
  end

  context "without messages" do
    let(:options) { {} }

    it "renders nothing" do
      expect(html).to be_empty
    end
  end
end
