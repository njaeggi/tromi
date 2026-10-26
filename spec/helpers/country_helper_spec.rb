# frozen_string_literal: true

require "rails_helper"

RSpec.describe CountryHelper, type: :helper do
  describe "#country_name" do
    it "returns translated country name" do
      expect(helper.country_name("IT")).to eq "Italy"
    end

    it "returns nil without code" do
      expect(helper.country_name(nil)).to be_nil
    end
  end

  describe "#country_select_options" do
    it "returns name and country code" do
      expect(helper.country_select_options).to include(["Italy", "IT"], ["Switzerland", "CH"])
    end
  end
end
