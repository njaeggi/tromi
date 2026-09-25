# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Form::TextField do
  let(:material) { build(:fabric) }

  subject(:html) do
    Components::Ui::BasicForm.new(model: material, path: materials_path, scope: "material") do |form|
      form.number_field(:unit_cost, placeholder: "Some Placeholder")
    end.render_in(view_context)
  end

  it "renders text input" do
    expect(page).to have_selector("input[type=\"number\"][name=\"material[unit_cost]\"]")
  end

  it "renders current attribute value" do
    expect(page).to have_field("Unit cost", with: 10.5)
  end

  it "renders with additional html option" do
    expect(page).to have_selector("input[placeholder=\"Some Placeholder\"]")
  end
end
