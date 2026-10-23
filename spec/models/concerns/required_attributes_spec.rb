# frozen_string_literal: true

require "rails_helper"

RSpec.describe RequiredAttributes do
  describe "#required_attribute?" do
    let(:model_class) do
      Class.new(ApplicationRecord) do
        self.table_name = "bill_of_materials"

        def self.name = "RequiredAttributesModel"

        belongs_to :material
        belongs_to :product, optional: true

        validates :presence, presence: true
        validates :numericality, numericality: true
        validates :numericality_allow_nil, numericality: { allow_nil: true }
        validates :numericality_allow_blank, numericality: { allow_blank: true }
        validates :length, length: { minimum: 1 }
      end
    end

    let(:record) { model_class.new }

    it "is true for presence validation" do
      expect(record.required_attribute?(:presence)).to be true
    end

    it "is true for numericality validation" do
      expect(record.required_attribute?(:numericality)).to be true
    end

    it "is true for required belongs_to foreign key" do
      expect(record.required_attribute?(:material_id)).to be true
    end

    it "is false without validation" do
      expect(record.required_attribute?(:position)).to be false
    end

    it "is false for numericality validation allowing nil" do
      expect(record.required_attribute?(:numericality_allow_nil)).to be false
    end

    it "is false for numericality validation allowing blank" do
      expect(record.required_attribute?(:numericality_allow_blank)).to be false
    end

    it "is false for other validation" do
      expect(record.required_attribute?(:length)).to be false
    end

    it "is false for optional belongs_to foreign key" do
      expect(record.required_attribute?(:product_id)).to be false
    end

    context "belongs_to not required by default" do
      before do
        model_class.belongs_to_required_by_default = false
      end

      it "is false for belongs_to foreign key" do
        expect(record.required_attribute?(:material_id)).to be false
      end
    end
  end
end
