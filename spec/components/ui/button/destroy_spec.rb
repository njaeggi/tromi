# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Button::Destroy do
  subject(:html) { described_class.new("/foo").render_in(view_context) }

  it "renders delete form with icon" do
    expect(page).to have_selector("form[action=\"/foo\"] button svg")
    expect(page).to have_selector("input[name=\"_method\"][value=\"delete\"]", visible: false)
    expect(page).to have_selector("button[data-turbo-confirm=\"Are you sure you want to delete this?\"]")
  end
end
