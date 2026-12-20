# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Users::Form do
  subject(:html) do
    described_class.new(
      user: User.new,
      path: users_path,
      cancel_path: users_path
    ).render_in(view_context)
  end

  it "renders details group fields" do
    expect(page).to have_text("Details")
    expect(page).to have_field("First name")
    expect(page).to have_field("Last name")
    expect(page).to have_field("E-Mail", type: "email")
  end

  it "renders actions" do
    expect(page).to have_button("Save")
    expect(page).to have_link("Cancel", href: users_path)
  end
end
