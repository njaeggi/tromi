# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Sessions::New do
  subject(:html) { described_class.new.render_in(view_context) }

  it "renders sign in form" do
    expect(page).to have_field("Email address", type: "email")
    expect(page).to have_field("Password", type: "password")
    expect(page).to have_button("Sign in")
  end
end
