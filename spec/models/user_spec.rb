# frozen_string_literal: true

require "rails_helper"

RSpec.describe User, type: :model do
  let(:user) { build(:user, email_address: " DOWNCASED@EXAMPLE.COM ") }

  it "downcases and strips the email address" do
    expect(user.email_address).to eq("downcased@example.com")
  end
end
