# frozen_string_literal: true

require "rails_helper"

RSpec.describe Material::Button, type: :model do
  let(:button) { create(:button) }

  describe "validations" do
    it "is valid" do
      expect(button).to be_valid
    end

    it "is invalid without composition" do
      button.composition = nil

      expect(button).to be_invalid
      expect(button.errors.full_messages).to eq ["Composition can't be blank"]
    end

    it "is invalid without size" do
      button.size = nil

      expect(button).to be_invalid
      expect(button.errors.full_messages).to eq ["Size can't be blank"]
    end

    it "is invalid with size of zero" do
      button.size = 0

      expect(button).to be_invalid
      expect(button.errors.full_messages).to eq ["Size must be greater than 0"]
    end

    it "is invalid with width present" do
      button.width = 10

      expect(button).to be_invalid
      expect(button.errors.full_messages).to eq ["Width must be blank"]
    end
  end
end
