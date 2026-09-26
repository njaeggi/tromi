# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Sessions::New do
  subject(:html) { described_class.new(**options).render_in(view_context) }

  let(:options) { {} }

  it "renders sign in form" do
    expect(page).to have_field("Email address", type: "email")
    expect(page).to have_field("Password", type: "password")
    expect(page).to have_button("Sign in")
  end

  context "with alert" do
    let(:options) { { alert: "Try another email address or password." } }

    it "renders alert" do
      expect(page).to have_text("Try another email address or password.")
    end
  end
end
