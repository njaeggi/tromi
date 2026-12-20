# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Users::Index do
  subject(:html) { described_class.new(users: [create(:user)]).render_in(view_context) }

  it "renders title, actions and users table" do
    expect(page).to have_text("Users")
    expect(page).to have_link("Add user", href: new_user_path)
    expect(page).to have_text("Tony Tromi")
  end
end
