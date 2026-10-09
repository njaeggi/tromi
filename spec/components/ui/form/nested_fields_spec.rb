# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Form::NestedFields do
  let(:product) { build(:product) }

  subject(:html) do
    Components::Ui::Form.new(model: product, path: products_path) do |form|
      form.nested_fields_for(:bill_of_materials, add_title: "Add row") do |nested_form|
        nested_form.number_field :quantity
      end
    end.render_in(view_context)
  end

  it "renders stimulus controller with placeholder" do
    expect(page).to have_selector(
      "[data-controller=\"nested-form\"][data-nested-form-placeholder-value=\"NEW_RECORD\"]"
    )
  end

  it "renders add button" do
    expect(page).to have_button("Add row")
    expect(page).to have_selector("button[type=\"button\"][data-action=\"nested-form#add\"]")
  end

  it "renders new record template" do
    expect(html).to include("name=\"product[bill_of_materials_attributes][NEW_RECORD][quantity]\"")
  end

  it "renders no rows without records" do
    expect(page).to have_no_selector("[data-nested-form-target=\"rows\"] [data-nested-form-row]")
  end

  context "with records" do
    before do
      product.bill_of_materials.build(quantity: 2.5)
      product.bill_of_materials.build(quantity: 4)
    end

    it "renders row for each record" do
      expect(page).to have_field("product[bill_of_materials_attributes][0][quantity]", with: "2.5")
      expect(page).to have_field("product[bill_of_materials_attributes][1][quantity]", with: "4")
    end

    it "renders remove button for each row" do
      expect(page).to have_selector("button[data-action=\"nested-form#remove\"]", count: 2)
    end

    it "does not render destroy field for new records" do
      expect(html).not_to include("[_destroy]")
    end
  end

  context "with persisted records" do
    let(:bill_of_material) { create(:bill_of_material, quantity: 2.5) }
    let(:product) { bill_of_material.product }

    it "renders destroy field" do
      expect(page).to have_selector(
        "[name=\"product[bill_of_materials_attributes][0][_destroy]\"]",
        visible: :hidden
      )
    end

    it "hides row already marked for destruction" do
      product.bill_of_materials.load.first.mark_for_destruction

      expect(page).to have_selector("[data-nested-form-row][hidden]", visible: :hidden)
    end
  end
end
