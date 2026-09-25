# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::BasicForm do
  let(:material) { build(:fabric) }

  subject(:html) do
    described_class.new(model: material, path: materials_path, scope: "material") do |form|
      form.submit "Custom submit label"
    end.render_in(view_context)
  end

  it "renders form with path" do
    expect(page).to have_selector("form[action=\"#{materials_path}\"]")
  end

  it "renders submit button" do
    expect(page).to have_button("Custom submit label", type: "submit")
  end
end
