# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Products::New do
  let(:collection) { create(:collection) }
  subject(:html) do
    described_class.new(
      product: collection.products.build,
      materials: []
    ).render_in(view_context)
  end

  it "renders title" do
    expect(page).to have_selector("h1", text: "New product")
  end

  it "renders back link" do
    expect(page).to have_link("Fall/Winter 2019 Larry", href: collection_path(collection))
  end

  it "renders form" do
    expect(page).to have_element(:form, action: collection_products_path(collection))
  end
end
