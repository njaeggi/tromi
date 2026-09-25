# frozen_string_literal: true

require "rails_helper"

RSpec.describe Material::Fabric, type: :model do
  let(:fabric) { create(:fabric) }

  describe "validations" do
    it "is valid" do
      expect(fabric).to be_valid
    end

    it "is invalid without composition" do
      fabric.composition = nil

      expect(fabric).to be_invalid
      expect(fabric.errors.full_messages).to eq ["Composition can't be blank"]
    end

    it "is invalid without width" do
      fabric.width = nil

      expect(fabric).to be_invalid
      expect(fabric.errors.full_messages).to eq ["Width is not a number"]
    end

    it "is invalid with width of zero" do
      fabric.width = 0

      expect(fabric).to be_invalid
      expect(fabric.errors.full_messages).to eq ["Width must be greater than 0"]
    end

    it "is invalid without weight" do
      fabric.weight = nil

      expect(fabric).to be_invalid
      expect(fabric.errors.full_messages).to eq ["Weight is not a number"]
    end

    it "is invalid with weight of zero" do
      fabric.weight = 0

      expect(fabric).to be_invalid
      expect(fabric.errors.full_messages).to eq ["Weight must be greater than 0"]
    end
  end
end
