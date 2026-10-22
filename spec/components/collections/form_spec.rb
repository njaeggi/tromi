# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Collections::Form do
  subject(:html) do
    described_class.new(
      collection: build(:collection),
      path: collections_path,
      cancel_path: collections_path
    ).render_in(view_context)
  end

  it "renders collection fields" do
    expect(page).to have_field("Name")
    expect(page).to have_field("Edition")
    expect(page).to have_field("Code")
  end

  it "renders actions" do
    expect(page).to have_button("Save")
    expect(page).to have_link("Cancel", href: collections_path)
  end
end
