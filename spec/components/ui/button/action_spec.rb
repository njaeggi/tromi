# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Button::Action do
  subject(:html) do
    described_class.new("/foo", title: "Sign out", icon: "log-out", method: :delete).render_in(view_context)
  end

  it "renders button inside form" do
    expect(page).to have_selector("form[action=\"/foo\"] button svg")
    expect(page).to have_selector("input[name=\"_method\"][value=\"delete\"]", visible: false)
    expect(page).to have_button("Sign out")
  end
end
