# frozen_string_literal: true

require "rails_helper"

RSpec.describe Material::Ribbon, type: :model do
  let(:ribbon) { create(:ribbon) }

  describe "validations" do
    it "is valid" do
      expect(ribbon).to be_valid
    end

    it "is invalid without width" do
      ribbon.width = nil

      expect(ribbon).to be_invalid
      expect(ribbon.errors.full_messages).to eq ["Width can't be blank"]
    end

    it "is invalid without composition" do
      ribbon.composition = nil

      expect(ribbon).to be_invalid
      expect(ribbon.errors.full_messages).to eq ["Composition can't be blank"]
    end

    it "is invalid with weight present" do
      ribbon.weight = 10

      expect(ribbon).to be_invalid
      expect(ribbon.errors.full_messages).to eq ["Weight must be blank"]
    end

    it "is valid without weight" do
      ribbon.weight = nil

      expect(ribbon).to be_valid
    end
  end
end
