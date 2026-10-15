# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Layout::Header do
  subject(:html) { described_class.new.render_in(view_context) }

  it "title link uses main content turbo frame" do
    expect(page).to have_selector("a[data-turbo-frame=\"main_content\"]", text: "Tromi")
  end

  it "renders sign out button" do
    expect(page).to have_button("Sign out")
    expect(page).to have_selector("form[action=\"/session\"]")
    expect(page).to have_selector("input[name=\"_method\"][value=\"delete\"]", visible: false)
  end
end
