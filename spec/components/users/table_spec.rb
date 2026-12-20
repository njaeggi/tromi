# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Users::Table do
  let(:user) { build(:user, email_address: "tony@tromi.local") }
  subject(:html) { described_class.new(users: [user]).render_in(view_context) }

  it "renders headers" do
    expect(page).to have_selector("th", text: "Name")
    expect(page).to have_selector("th", text: "E-Mail")
  end

  it "renders records" do
    expect(page).to have_selector("td", exact_text: "Tony Tromi")
    expect(page).to have_selector("td", exact_text: "tony@tromi.local")
  end
end
