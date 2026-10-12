# frozen_string_literal: true

require "rails_helper"

RSpec.describe "nested form controller", type: :system do
  def render_nested_fields(product)
    render_component do
      render Components::Ui::Form.new(model: product, path: products_path) do |form|
        form.nested_fields_for(:bill_of_materials, add_title: "Add row") do |nested_form|
          nested_form.number_field :quantity
        end
      end
    end
  end

  it "add rows" do
    render_nested_fields(build(:product))

    click_on "Add row"
    click_on "Add row"

    expect(page).to have_selector("[data-nested-form-row]", count: 2)
  end

  describe "remove" do
    it "removes new row" do
      render_nested_fields(build(:product))

      click_on "Add row"
      all("button[data-action=\"nested-form#remove\"]").first.click

      expect(page).to have_no_selector("[data-nested-form-row]")
    end

    it "hides persisted row and marks for destruction" do
      render_nested_fields(create(:bill_of_material).product)

      all("button[data-action=\"nested-form#remove\"]").first.click

      expect(page).to have_no_selector("[data-nested-form-row]")
      expect(
        find("[name=\"product[bill_of_materials_attributes][0][_destroy]\"]", visible: :hidden).value
      ).to eq("1")
    end
  end
end
