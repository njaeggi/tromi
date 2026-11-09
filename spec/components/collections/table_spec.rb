# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Collections::Table do
  let(:collection) { create(:collection) }
  subject(:html) { described_class.new(collections: [collection]).render_in(view_context) }

  before do
    create_list(:product, 2, collection:)
  end

  it "renders headers" do
    expect(page).to have_selector("th", text: "Collection")
    expect(page).to have_selector("th", text: "Edition")
    expect(page).to have_selector("th", text: "Products")
  end

  it "links cells to collection" do
    expect(page).to have_link("Larry", href: collection_path(collection))
    expect(page).to have_link("Fall/Winter 2019", href: collection_path(collection))
    expect(page).to have_link("2", href: collection_path(collection))
  end
end
