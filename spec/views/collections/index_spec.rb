# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Collections::Index do
  let(:collection) { create(:collection) }
  subject(:html) { described_class.new(collections: [collection]).render_in(view_context) }

  it "renders title" do
    expect(page).to have_selector("h1", text: "Collections")
  end

  it "renders new button" do
    expect(page).to have_link("New", href: new_collection_path)
  end

  it "renders table" do
    create_list(:product, 2, collection:)

    expect(page).to have_selector("th", text: "Collection")
    expect(page).to have_selector("th", text: "Edition")
    expect(page).to have_selector("th", text: "Products")
    expect(page).to have_selector("td", text: "Larry")
    expect(page).to have_selector("td", text: "Fall/Winter 2019")
    expect(page).to have_selector("td", text: "2")
    expect(page).to have_link(href: collection_path(collection))
  end
end
