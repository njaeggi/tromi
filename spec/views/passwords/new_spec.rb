# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Passwords::New do
  subject(:html) { described_class.new.render_in(view_context) }

  it "renders reset request form" do
    expect(page).to have_text("Forgot your password?")
    expect(page).to have_field("Email address")
    expect(page).to have_button("Send reset link")
  end
end
