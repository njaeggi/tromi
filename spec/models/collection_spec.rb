# frozen_string_literal: true

require "rails_helper"

RSpec.describe Collection, type: :model do
  let(:collection) { create(:collection) }

  describe "validations" do
    it "is valid" do
      expect(collection).to be_valid
    end

    it "is invalid without name" do
      collection.name = nil

      expect(collection).to be_invalid
      expect(collection.errors.full_messages).to eq ["Name can't be blank"]
    end

    it "is invalid without code" do
      collection.code = nil

      expect(collection).to be_invalid
      expect(collection.errors.full_messages).to eq ["Code can't be blank"]
    end

    it "is invalid with duplicate code" do
      create(:collection, code: "SP")
      collection.code = "SP"

      expect(collection).to be_invalid
      expect(collection.errors.full_messages).to eq ["Code has already been taken"]
    end
  end

  it "counts products" do
    create_list(:product, 2, collection:)

    expect(collection.reload.products_count).to eq 2
  end

  describe "#to_s" do
    it "returns name with edition" do
      expect(collection.to_s).to eq "Fall/Winter 2019 Larry"
    end

    it "returns name without edition" do
      collection.edition = nil

      expect(collection.to_s).to eq "Larry"
    end
  end

  describe "#destroy" do
    it "is prevent if collection with products" do
      create(:product, collection:)

      expect { collection.destroy }.not_to change(Collection, :count)
      expect(collection.errors.full_messages).to eq [
        "Cannot be deleted because it is still referenced by products."
      ]
    end
  end
end
