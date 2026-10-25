# frozen_string_literal: true

require "rails_helper"

RSpec.describe Material::Button, type: :model do
  let(:button) { create(:button) }

  describe "validations" do
    it "is valid" do
      expect(button).to be_valid
    end

    it "is invalid without width" do
      button.width = nil

      expect(button).to be_invalid
      expect(button.errors.full_messages).to eq ["Width can't be blank"]
    end

    it "is invalid with weight present" do
      button.weight = 10

      expect(button).to be_invalid
      expect(button.errors.full_messages).to eq ["Weight must be blank"]
    end
  end
end
