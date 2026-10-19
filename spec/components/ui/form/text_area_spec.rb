# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Form::TextArea do
  let(:product) { build(:product) }

  subject(:html) do
    Components::Ui::Form.new(model: product, path: products_path) do |form|
      form.text_area(:care_instructions, placeholder: "Some Placeholder")
    end.render_in(view_context)
  end

  it "renders textarea" do
    expect(page).to have_selector("textarea[name=\"product[care_instructions]\"]")
  end

  it "renders current attribute value" do
    expect(page).to have_field("Care instructions", with: "Wash inside out\nWash with similar colours")
  end

  it "renders with additional html option" do
    expect(page).to have_selector("textarea[placeholder=\"Some Placeholder\"]")
  end
end
