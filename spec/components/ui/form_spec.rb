# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Form do
  let(:material) { build(:fabric) }

  subject(:html) do
    described_class.new(model: material, path: materials_path, scope: "material") do |form|
      form.submit "Custom submit label"
    end.render_in(view_context)
  end

  it "renders form with path" do
    expect(page).to have_element(:form, action: materials_path)
  end

  it "renders submit button" do
    expect(page).to have_button("Custom submit label", type: "submit")
  end

  it "renders no base errors" do
    expect(page).to have_no_element(role: "alert")
  end

  describe "#group" do
    context "with hint" do
      subject(:html) do
        described_class.new(model: material, path: materials_path, scope: "material") do |form|
          form.group("Details", hint: "How the material is named.") { form.text_field :name }
        end.render_in(view_context)
      end

      it "renders title and hint" do
        expect(page).to have_selector("section h2", text: "Details")
        expect(page).to have_selector("section p", text: "How the material is named.")
      end

      it "renders fields" do
        expect(page.find("section")).to have_field("Name")
      end
    end

    context "without hint" do
      subject(:html) do
        described_class.new(model: material, path: materials_path, scope: "material") do |form|
          form.group("Details") { form.text_field :name }
        end.render_in(view_context)
      end

      it "does not render hint" do
        expect(page).to have_no_selector("section h2 + p")
      end
    end
  end

  context "with errors" do
    before do
      material.errors.add(:base, "Help! Help! Something is not working")
    end

    it "renders base errors" do
      expect(page.find("form")).to have_element(role: "alert", text: "Help! Help! Something is not working")
    end

    it "does not render attribute errors" do
      material.errors.add(:name, :blank)

      expect(page).to have_no_element(role: "alert", text: "can't be blank")
    end
  end
end
