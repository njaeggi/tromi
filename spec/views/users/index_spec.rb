# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Users::Index do
  subject(:html) { described_class.new(users: [create(:user)]).render_in(view_context) }

  it "renders title and users table" do
    expect(page).to have_text("Users")
    expect(page).to have_text("Tony Tromi")
  end
end
