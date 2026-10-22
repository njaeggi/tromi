# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Form::NestedFields do
  let(:product) { build(:product) }
  let(:sortable) { false }

  subject(:html) do
    Components::Ui::Form.new(model: product, path: collections_path) do |form|
      form.nested_fields_for(:bill_of_materials, sortable:) do |nested_form|
        nested_form.number_field :quantity
      end
    end.render_in(view_context)
  end

  it "renders stimulus controller with placeholder" do
    expect(page).to have_element(data: { controller: "nested-form", nested_form_placeholder_value: "NEW_RECORD" })
  end

  it "renders add button" do
    expect(page).to have_button("Add entry")
    expect(page).to have_element(:button, type: "button", data: { action: "nested-form#add" })
  end

  it "renders new record template" do
    expect(html).to include("name=\"product[bill_of_materials_attributes][NEW_RECORD][quantity]\"")
  end

  it "renders no rows without records" do
    expect(page).to have_no_element(data: { nested_form_row: true })
  end

  it "renders no sortable controller" do
    expect(page).to have_no_element(data: { controller: "sortable" })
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
      expect(page).to have_element(:button, data: { action: "nested-form#remove" }, count: 2)
    end

    it "does not render destroy field for new records" do
      expect(html).not_to include("[_destroy]")
    end
  end

  context "with persisted records" do
    let(:bill_of_material) { create(:bill_of_material, quantity: 2.5) }
    let(:product) { bill_of_material.product }

    it "renders destroy field" do
      expect(page).to have_element(name: "product[bill_of_materials_attributes][0][_destroy]", visible: :hidden)
    end

    it "hides row already marked for destruction" do
      product.bill_of_materials.load.first.mark_for_destruction

      expect(page).to have_element(hidden: true, data: { nested_form_row: true }, visible: :hidden)
    end
  end

  context "sortable" do
    let(:sortable) { true }

    before { product.bill_of_materials.build(quantity: 2.5, position: 3) }

    it "renders sort handle and position field" do
      expect(page).to have_element(data: { controller: "sortable" })
      expect(page).to have_element(data: { sortable_handle: true })
      expect(page).to have_element(name: "product[bill_of_materials_attributes][0][position]", value: "3",
                                   visible: :hidden)
    end
  end
end
