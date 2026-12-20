# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Users::New do
  subject(:html) { described_class.new(user: User.new).render_in(view_context) }

  it "renders form" do
    expect(page).to have_text("New user")
    expect(page).to have_link("Users", href: users_path)
    expect(page).to have_element(:form, action: users_path)
  end
end
