# frozen_string_literal: true

require "rails_helper"

RSpec.describe "nested form controller", type: :system do
  def render_nested_fields(product)
    render_component do
      Components::Ui::Form(model: product, path: collections_path) do |form|
        form.nested_fields_for(:bill_of_materials) do |nested_form|
          nested_form.number_field :quantity
        end
      end
    end
  end

  it "add rows" do
    render_nested_fields(build(:product))

    click_on "Add entry"
    click_on "Add entry"

    expect(page).to have_element(data: { nested_form_row: true }, count: 2)
  end

  describe "remove" do
    it "removes new row" do
      render_nested_fields(build(:product))

      click_on "Add entry"
      all("button[data-action=\"nested-form#remove\"]").first.click

      expect(page).to have_no_element(data: { nested_form_row: true })
    end

    it "hides persisted row and marks for destruction" do
      render_nested_fields(create(:bill_of_material).product)

      all("button[data-action=\"nested-form#remove\"]").first.click

      expect(page).to have_no_element(data: { nested_form_row: true })
      expect(
        find("[name=\"product[bill_of_materials_attributes][0][_destroy]\"]", visible: :hidden).value
      ).to eq("1")
    end
  end
end
