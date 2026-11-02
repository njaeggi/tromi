# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Form::CheckboxField do
  let(:material) { build(:fabric) }

  subject(:html) do
    Components::Ui::Form.new(model: material, path: materials_path, scope: "material") do |form|
      form.checkbox_field(:animal_origin, hint: "Some hint")
    end.render_in(view_context)
  end

  it "renders checkbox with label and hint" do
    expect(page).to have_field("Animal origin", type: "checkbox", checked: false)
    expect(page).to have_field("material[animal_origin]", type: "hidden", with: "0", visible: false)
    expect(page).to have_text("Some hint")
  end

  it "renders current attribute value" do
    material.animal_origin = true

    expect(page).to have_field("Animal origin", type: "checkbox", checked: true)
  end
end
