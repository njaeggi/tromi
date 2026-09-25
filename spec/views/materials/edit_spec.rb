# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Materials::Edit do
  let(:material) { create(:fabric) }
  subject(:html) { described_class.new(material:).render_in(view_context) }

  it "renders form" do
    expect(page).to have_selector("form[action=\"#{material_path(material)}\"]")
  end
end
