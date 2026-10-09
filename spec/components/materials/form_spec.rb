# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Materials::Form do
  subject(:html) do
    described_class.new(material:, path: materials_path).render_in(view_context)
  end

  context "fabric" do
    let(:material) { build(:fabric) }

    it "renders fabric fields" do
      expect(page).to have_field("Name")
      expect(page).to have_field("SKU")
      expect(page).to have_field("Quantity")
      expect(page).to have_field("Unit cost")
      expect(page).to have_field("Composition")
      expect(page).to have_field("Width")
      expect(page).to have_field("Weight")
    end

    it "renders submit button" do
      expect(page).to have_button("Save")
    end
  end

  context "ribbon" do
    let(:material) { build(:ribbon) }

    it "renders ribbon fields" do
      expect(page).to have_field("Name")
      expect(page).to have_field("SKU")
      expect(page).to have_field("Quantity")
      expect(page).to have_field("Unit cost")
      expect(page).to have_field("Composition")
      expect(page).to have_field("Width")
    end

    it "does not render other fields" do
      expect(page).to have_no_field("Weight")
    end
  end

  context "thread" do
    let(:material) { build(:thread) }

    it "renders thread specific fields" do
      expect(page).to have_field("Name")
      expect(page).to have_field("SKU")
      expect(page).to have_field("Quantity")
      expect(page).to have_field("Unit cost")
      expect(page).to have_field("Composition")
      expect(page).to have_field("Weight")
    end

    it "does not render other fields" do
      expect(page).to have_no_field("Width")
    end
  end

  context "trim" do
    let(:material) { build(:trim) }

    it "renders thread specific fields" do
      expect(page).to have_field("Name")
      expect(page).to have_field("SKU")
      expect(page).to have_field("Quantity")
      expect(page).to have_field("Unit cost")
    end

    it "does not render other fields" do
      expect(page).to have_no_field("Composition")
      expect(page).to have_no_field("Weight")
      expect(page).to have_no_field("Width")
    end
  end

  context "persisted" do
    let(:material) { create(:trim) }

    it "disables unit cost" do
      expect(page).to have_field("Unit cost", disabled: true)
    end
  end

  context "with non existing material type" do
    let(:material) { build(:fabric, type: "Material::Thatdoesntexist") }

    it "raises an error" do
      expect { html }.to raise_error(KeyError)
    end
  end
end
