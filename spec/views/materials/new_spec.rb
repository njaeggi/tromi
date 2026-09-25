# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Materials::New do
  let(:material) { Material::Fabric.new }
  subject(:html) { described_class.new(material:).render_in(view_context) }

  it "renders form" do
    expect(page).to have_selector("form[action=\"#{materials_path}\"]")
  end
end
