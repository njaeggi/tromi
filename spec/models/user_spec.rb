# frozen_string_literal: true

require "rails_helper"

RSpec.describe User, type: :model do
  let(:user) { create(:user, email_address: " DOWNCASED@EXAMPLE.COM ") }

  it "downcases and strips the email address" do
    expect(user.email_address).to eq("downcased@example.com")
  end

  describe "validations" do
    it "is valid" do
      expect(user).to be_valid
    end

    it "is invalid without first_name" do
      user.first_name = ""

      expect(user).to be_invalid
      expect(user.errors.full_messages).to eq ["First name can't be blank"]
    end

    it "is invalid without last_name" do
      user.last_name = ""

      expect(user).to be_invalid
      expect(user.errors.full_messages).to eq ["Last name can't be blank"]
    end

    it "is invalid without email" do
      user.email_address = ""

      expect(user).to be_invalid
      expect(user.errors.full_messages).to eq ["E-Mail can't be blank"]
    end

    it "is invalid with invalid email format" do
      user.email_address = "yeahthisisnotanemail"

      expect(user).to be_invalid
      expect(user.errors.full_messages).to eq ["E-Mail is invalid"]
    end

    it "is invalid with duplicated email" do
      user2 = build(:user, email_address: user.email_address)

      expect(user2).to be_invalid
      expect(user2.errors.full_messages).to eq ["E-Mail has already been taken"]
    end

    it "is invalid with short password" do
      user.password = "123"
      user.password_confirmation = "123"

      expect(user).to be_invalid
      expect(user.errors.full_messages).to eq ["Password is too short (minimum is 15 characters)"]
    end

    it "is invalid if password confirmation does not match password" do
      user.password = "somenewpassword"

      expect(user).to be_invalid
      expect(user.errors.full_messages).to eq ["Password confirmation doesn't match Password"]
    end
  end

  it "does not allow to delete user with material quantity logs" do
    create(:material_quantity_log, user:)

    expect { user.destroy }.to raise_error(ActiveRecord::DeleteRestrictionError)
  end

  describe "#to_s" do
    it "returns full name" do
      expect(user.to_s).to eq "Tony Tromi"
    end
  end

  describe "#active?" do
    it "returns true without deactivated_at" do
      expect(user).to be_active
    end

    it "returns false with deactivated_at" do
      user.deactivated_at = Time.current

      expect(user).not_to be_active
    end
  end

  describe "#activate!" do
    it "activates user" do
      user.deactivated_at = Time.current

      user.activate!

      expect(user.reload.deactivated_at).to be_nil
    end
  end

  describe "#deactivate!" do
    it "deactivates user and destroys sessions" do
      user.sessions.create!

      user.deactivate!

      expect(user.reload.deactivated_at).to be_present
      expect(user.sessions).to be_empty
    end
  end

  describe "active scope" do
    it "returns only active users" do
      create(:user).deactivate!

      expect(described_class.active).to eq([user])
    end
  end
end
