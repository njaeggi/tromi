# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Form::SelectField do
  let(:bill_of_material) { build(:bill_of_material, material_id: 2) }

  subject(:html) do
    Components::Ui::Form.new(model: bill_of_material, path: collections_path) do |form|
      form.select_field(:material_id, [["Denim", 1], ["Thread", 2]], data: { foo: "bar" })
    end.render_in(view_context)
  end

  it "renders select with choices" do
    expect(page).to have_select("Material", options: ["Please select", "Denim", "Thread"])
    expect(page).to have_element(:select, data: { foo: "bar" })
  end

  it "renders placeholder as empty option" do
    expect(page).to have_element(:option, value: "", text: "Please select")
  end

  it "renders current value" do
    expect(page).to have_select("Material", selected: "Thread")
  end
end
