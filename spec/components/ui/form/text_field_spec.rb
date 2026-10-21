# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Form::TextField do
  let(:material) { build(:fabric) }

  subject(:html) do
    Components::Ui::Form.new(model: material, path: materials_path, scope: "material") do |form|
      form.text_field(:name, placeholder: "Some Placeholder")
    end.render_in(view_context)
  end

  it "renders text input" do
    expect(page).to have_field("material[name]", type: "text")
  end

  it "renders current attribute value" do
    expect(page).to have_field("Name", with: "Black Washed Denim")
  end

  it "renders with additional html option" do
    expect(page).to have_field(placeholder: "Some Placeholder")
  end
end
