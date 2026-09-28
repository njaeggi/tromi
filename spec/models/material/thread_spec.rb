# frozen_string_literal: true

require "rails_helper"

RSpec.describe Material::Thread, type: :model do
  let(:thread) { create(:thread) }

  describe "validations" do
    it "is valid" do
      expect(thread).to be_valid
    end

    it "is invalid without composition" do
      thread.composition = nil

      expect(thread).to be_invalid
      expect(thread.errors.full_messages).to eq ["Composition can't be blank"]
    end

    it "is invalid without weight" do
      thread.weight = nil

      expect(thread).to be_invalid
      expect(thread.errors.full_messages).to eq ["Weight can't be blank"]
    end

    it "is invalid with width present" do
      thread.width = 10

      expect(thread).to be_invalid
      expect(thread.errors.full_messages).to eq ["Width must be blank"]
    end

    it "is valid without width" do
      thread.width = nil

      expect(thread).to be_valid
    end
  end
end
