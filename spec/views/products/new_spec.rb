# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Products::New do
  subject(:html) { described_class.new(product: Product.new, materials: []).render_in(view_context) }

  it "renders title" do
    expect(page).to have_selector("h1", text: "New product")
  end

  it "renders form" do
    expect(page).to have_selector("form[action=\"#{products_path}\"]")
  end
end
