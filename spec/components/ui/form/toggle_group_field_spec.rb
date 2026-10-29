# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Form::ToggleGroupField do
  context "with object" do
    let(:product) { build(:product, line: "W") }

    subject(:html) do
      Components::Ui::Form.new(model: product, path: collections_path) do |form|
        form.toggle_group_field(:line, ["M", "W", "U"], data: { foo: "bar" })
      end.render_in(view_context)
    end

    it "renders radio for each option inside fieldset" do
      expect(page).to have_element(:legend, text: "Line*")
      expect(page).to have_field("M", type: "radio", with: "M", visible: false)
      expect(page).to have_field("W", type: "radio", with: "W", visible: false)
      expect(page).to have_field("U", type: "radio", with: "U", visible: false)
      expect(page).to have_element(:input, name: "product[line]", data: { foo: "bar" }, count: 3, visible: false)
    end

    it "selects current value" do
      expect(page).to have_field("W", type: "radio", checked: true, visible: false)
      expect(page).to have_field("M", type: "radio", checked: false, visible: false)
    end
  end

  context "without object" do
    subject(:html) do
      Components::Ui::Form.new(path: collections_path) do |form|
        form.toggle_group_field(:size, ["S", "M", "L"], label: "Size")
      end.render_in(view_context)
    end

    it "renders unscoped radios with first option selected" do
      expect(page).to have_element(:legend, text: "Size")
      expect(page).to have_element(:input, name: "size", count: 3, visible: false)
      expect(page).to have_field("S", type: "radio", checked: true, visible: false)
      expect(page).to have_field("M", type: "radio", checked: false, visible: false)
    end
  end
end
