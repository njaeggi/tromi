# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Collections::Edit do
  let(:collection) { create(:collection) }
  subject(:html) { described_class.new(collection:).render_in(view_context) }

  it "renders title with back link" do
    expect(page).to have_selector("h1", text: "Edit collection")
    expect(page).to have_link("Fall/Winter 2019 Larry", href: collection_path(collection))
  end

  it "renders form" do
    expect(page).to have_element(:form, action: collection_path(collection))
  end
end
