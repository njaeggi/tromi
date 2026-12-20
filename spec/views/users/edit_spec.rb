# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Users::Edit do
  let(:user) { create(:user) }
  subject(:html) { described_class.new(user:).render_in(view_context) }

  it "renders form" do
    expect(page).to have_text("Edit Tony Tromi")
    expect(page).to have_link("Users", href: users_path)
    expect(page).to have_element(:form, action: user_path(user))
  end
end
