# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Passwords::Edit do
  subject(:html) { described_class.new(token: "abc").render_in(view_context) }

  it "renders form" do
    expect(page).to have_text("Update your password")
    expect(page).to have_field("New password", type: "password")
    expect(page).to have_field("Repeat new password", type: "password")
    expect(page).to have_button("Save")
  end
end
