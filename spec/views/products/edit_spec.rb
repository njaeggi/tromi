# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Products::Edit do
  let(:product) { create(:product) }
  subject(:html) { described_class.new(product:, materials: []).render_in(view_context) }

  it "renders back link" do
    expect(page).to have_link("Fall/Winter 2019 Larry", href: collection_path(product.collection))
  end

  it "renders form" do
    expect(page).to have_element(:form, action: collection_product_path(product.collection, product))
  end
end
