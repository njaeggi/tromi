# frozen_string_literal: true

require "rails_helper"

RSpec.describe ApplicationRecord do
  describe "#human_enum_name" do
    it "translates enum value" do
      expect(Product.human_enum_name(:line, "M")).to eq "Menswear"
    end
  end
end
