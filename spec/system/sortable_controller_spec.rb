# frozen_string_literal: true

require "rails_helper"

RSpec.describe "sortable controller", type: :system do
  before do
    product = create(:bill_of_material, quantity: 2.5).product

    render_component do
      render Components::Ui::Form.new(model: product, path: products_path) do |form|
        form.nested_fields_for(:bill_of_materials, sortable: true) do |nested_form|
          nested_form.number_field :quantity
        end
      end
    end
  end

  it "updates positions on add and drag" do
    click_on "Add entry"
    within("[data-nested-form-row]:nth-of-type(2)") { fill_in "Quantity", with: "4" }
    click_on "Add entry"
    within("[data-nested-form-row]:nth-of-type(3)") { fill_in "Quantity", with: "6" }
    click_on "Add entry"
    within("[data-nested-form-row]:nth-of-type(4)") { fill_in "Quantity", with: "8" }

    within("[data-nested-form-row]:nth-of-type(4)") { expect(page).to have_field(type: :hidden, with: "3") }

    find("[data-nested-form-row]:nth-of-type(4) [data-sortable-handle]")
      .drag_to(find("[data-nested-form-row]:nth-of-type(1)"))

    within("[data-nested-form-row]:nth-of-type(1)") do
      expect(page).to have_field("Quantity", with: "8")
      expect(page).to have_field(type: :hidden, with: "0")
    end
    within("[data-nested-form-row]:nth-of-type(2)") do
      expect(page).to have_field("Quantity", with: "2.5")
      expect(page).to have_field(type: :hidden, with: "1")
    end
    within("[data-nested-form-row]:nth-of-type(3)") do
      expect(page).to have_field("Quantity", with: "4")
      expect(page).to have_field(type: :hidden, with: "2")
    end
    within("[data-nested-form-row]:nth-of-type(4)") do
      expect(page).to have_field("Quantity", with: "6")
      expect(page).to have_field(type: :hidden, with: "3")
    end

    find("[data-nested-form-row]:nth-of-type(2) [data-sortable-handle]")
      .drag_to(find("[data-nested-form-row]:nth-of-type(4)"))

    within("[data-nested-form-row]:nth-of-type(1)") do
      expect(page).to have_field("Quantity", with: "8")
      expect(page).to have_field(type: :hidden, with: "0")
    end
    within("[data-nested-form-row]:nth-of-type(2)") do
      expect(page).to have_field("Quantity", with: "4")
      expect(page).to have_field(type: :hidden, with: "1")
    end
    within("[data-nested-form-row]:nth-of-type(3)") do
      expect(page).to have_field("Quantity", with: "6")
      expect(page).to have_field(type: :hidden, with: "2")
    end
    within("[data-nested-form-row]:nth-of-type(4)") do
      expect(page).to have_field("Quantity", with: "2.5")
      expect(page).to have_field(type: :hidden, with: "3")
    end

    find("[data-nested-form-row]:nth-of-type(3) [data-sortable-handle]")
      .drag_to(find("[data-nested-form-row]:nth-of-type(2)"))

    within("[data-nested-form-row]:nth-of-type(1)") do
      expect(page).to have_field("Quantity", with: "8")
      expect(page).to have_field(type: :hidden, with: "0")
    end
    within("[data-nested-form-row]:nth-of-type(2)") do
      expect(page).to have_field("Quantity", with: "6")
      expect(page).to have_field(type: :hidden, with: "1")
    end
    within("[data-nested-form-row]:nth-of-type(3)") do
      expect(page).to have_field("Quantity", with: "4")
      expect(page).to have_field(type: :hidden, with: "2")
    end
    within("[data-nested-form-row]:nth-of-type(4)") do
      expect(page).to have_field("Quantity", with: "2.5")
      expect(page).to have_field(type: :hidden, with: "3")
    end
  end
end
