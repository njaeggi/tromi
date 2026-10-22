# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Collections::New do
  subject(:html) { described_class.new(collection: Collection.new).render_in(view_context) }

  it "renders title with back link" do
    expect(page).to have_selector("h1", text: "New collection")
    expect(page).to have_link("Collections", href: collections_path)
  end

  it "renders form" do
    expect(page).to have_element(:form, action: collections_path)
  end
end
