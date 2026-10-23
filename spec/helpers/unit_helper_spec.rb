# frozen_string_literal: true

require "rails_helper"

RSpec.describe UnitHelper, type: :helper do
  describe "#human_unit" do
    it "returns translated unit" do
      expect(helper.human_unit(:gsm)).to eq "g/m²"
    end

    it "returns nil without unit" do
      expect(helper.human_unit(nil)).to be_nil
    end
  end
end
