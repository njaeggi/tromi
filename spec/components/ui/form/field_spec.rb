# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Form::Field do
  let(:material) { build(:fabric) }

  let(:field_class) do
    Class.new(described_class) do
      def render_input
        @form.text_field(@attribute, **input_options)
      end
    end
  end

  subject(:html) do
    Components::Ui::Form.new(model: material, path: materials_path, scope: "material") do |form|
      form.field_for(field_class, attribute, **field_options)
    end.render_in(view_context)
  end

  let(:attribute) { :name }
  let(:field_options) { {} }

  context "valid" do
    it "renders input with default label" do
      expect(page).to have_field("Name", type: "text")
    end

    it "does not render error message" do
      expect(page).to have_no_text("can't be blank")
    end

    it "does not render hint" do
      expect(page).to have_no_selector(".text-xs.text-muted")
    end

    context "with custom label" do
      let(:field_options) { { label: "Custom Label" } }

      it "renders custom label" do
        expect(page).to have_selector("label", text: "Custom Label")
      end
    end

    context "with hint" do
      let(:field_options) { { hint: "Shome important information" } }

      it "renders hint" do
        expect(page).to have_text "Shome important information"
      end
    end

    it "does not render addons" do
      expect(page).to have_no_selector("div.input-field")
    end

    context "with addons" do
      let(:field_options) { { prefix: "CHF", suffix: "cm" } }

      it "renders addons around input" do
        expect(page).to have_selector("div.input-field span:first-child", exact_text: "CHF")
        expect(page).to have_selector("div.input-field span:last-child", exact_text: "cm")
        expect(page).to have_selector("div.input-field input")
      end
    end
  end

  describe "required attribute" do
    it "renders required marker" do
      expect(page).to have_selector("label", exact_text: "Name*")
    end

    context "optional attribute" do
      let(:attribute) { :supplier }

      it "does not render required marker" do
        expect(page).to have_selector("label", exact_text: "Supplier")
      end
    end
  end

  context "readonly attribute" do
    let(:attribute) { :unit_cost }

    it "renders enabled for new record" do
      expect(page).to have_field("Unit cost", disabled: false)
    end

    context "edit" do
      before do
        material.save!
      end

      it "renders disabled" do
        expect(page).to have_field("Unit cost", disabled: true)
      end
    end
  end

  context "invalid" do
    before do
      material.name = ""
      expect(material).not_to be_valid
    end

    it "renders input field with error" do
      expect(page).to have_selector(".text-red-600", text: "can't be blank")
    end
  end
end
