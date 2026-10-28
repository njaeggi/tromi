# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::NameWithSku do
  subject(:html) { described_class.new(build(:fabric, sku: "FABRIC-1")).render_in(view_context) }

  it "renders name and sku" do
    expect(page).to have_selector("div", exact_text: "Black Washed Denim")
    expect(page).to have_selector("div.text-muted", exact_text: "FABRIC-1")
  end
end
