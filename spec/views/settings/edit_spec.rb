# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Settings::Edit do
  let(:setting) { create(:setting) }
  subject(:html) { described_class.new(setting:).render_in(view_context) }

  it "renders form" do
    expect(page).to have_selector("form[action=\"/settings\"]")
    expect(page).to have_button("Save")
  end

  it "renders settings in different groups" do
    expect(page).to have_selector("h2", text: "General")
  end
end
