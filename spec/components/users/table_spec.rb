# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Users::Table do
  let(:user) { create(:user, email_address: "tony@tromi.local") }
  subject(:html) { described_class.new(users: [user]).render_in(view_context) }

  it "renders headers" do
    expect(page).to have_selector("th", text: "Name")
    expect(page).to have_selector("th", text: "E-Mail")
    expect(page).to have_selector("th", text: "Status")
    expect(page).to have_selector("th", text: "Last sign in")
  end

  context "with active user" do
    it "renders records" do
      expect(page).to have_selector("td", exact_text: "Tony Tromi")
      expect(page).to have_selector("td", exact_text: "tony@tromi.local")
      expect(page).to have_selector("td", exact_text: "Active")
      expect(page).to have_selector("td", exact_text: "20 Dec 14:30")
    end

    it "renders never without last sign in" do
      user.update!(last_sign_in_at: nil)

      expect(page).to have_selector("td", exact_text: "Never")
    end

    it "renders actions" do
      expect(page).to have_link(href: edit_user_path(user))
    end

    it "renders deactivate action" do
      expect(page).to have_button("Deactivate", visible: false)
      expect(page).to have_no_button("Activate", visible: false)
    end
  end

  context "with deactivated user" do
    before do
      user.deactivate!
    end

    it "renders activate action" do
      expect(page).to have_button("Activate", visible: false)
      expect(page).to have_no_button("Deactivate", visible: false)
    end
  end
end
