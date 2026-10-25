# frozen_string_literal: true

require "rails_helper"

RSpec.describe Material::Trim, type: :model do
  let(:trim) { create(:trim) }

  describe "validations" do
    it "is valid" do
      expect(trim).to be_valid
    end

    it "is invalid with composition present" do
      trim.composition = "100% cotton"

      expect(trim).to be_invalid
      expect(trim.errors.full_messages).to eq ["Composition must be blank"]
    end
  end
end
