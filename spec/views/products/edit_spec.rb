# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Products::Edit do
  let(:product) { create(:product) }
  subject(:html) { described_class.new(product:, materials: []).render_in(view_context) }

  it "renders form" do
    expect(page).to have_selector("form[action=\"#{product_path(product)}\"]")
  end
end
