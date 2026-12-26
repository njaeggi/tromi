# frozen_string_literal: true

require "rails_helper"

RSpec.describe UserMailer do
  describe "#password_reset" do
    let(:user) { create(:user, email_address: "tony@example.com") }
    let(:mail) { described_class.password_reset(user) }
    let(:body) { Capybara.string(mail.body.decoded) }

    it "renders mail content" do
      expect(mail.subject).to eq("Reset your Tromi password")

      expect(body).to have_text("Hi Tony")
      expect(body).to have_text("This link expires in 15 minutes and can only be used once.")
    end
  end
end
