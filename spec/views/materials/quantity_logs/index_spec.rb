# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Materials::QuantityLogs::Index do
  let(:quantity_log) { create(:material_quantity_log) }
  subject(:html) { described_class.new(quantity_logs: [quantity_log]).render_in(view_context) }

  it "renders page title" do
    expect(page).to have_selector("h1", text: "Transactions")
  end

  it "renders quantity logs table in turbo frame" do
    expect(page).to have_selector("turbo-frame#table_frame td", text: "Black Washed Denim")
  end
end
