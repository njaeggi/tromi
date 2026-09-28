# frozen_string_literal: true

require "rails_helper"

RSpec.describe Material::Trim, type: :model do
  let(:trim) { create(:trim) }

  describe "validations" do
    it "is valid" do
      expect(trim).to be_valid
    end

    it "is invalid with width present" do
      trim.width = 10

      expect(trim).to be_invalid
      expect(trim.errors.full_messages).to eq ["Width must be blank"]
    end

    it "is invalid with weight present" do
      trim.weight = 10

      expect(trim).to be_invalid
      expect(trim.errors.full_messages).to eq ["Weight must be blank"]
    end

    it "is invalid with composition present" do
      trim.composition = "100% cotton"

      expect(trim).to be_invalid
      expect(trim.errors.full_messages).to eq ["Composition must be blank"]
    end
  end
end
