# frozen_string_literal: true

require "rails_helper"

RSpec.describe TimestampHelper, type: :helper do
  let(:material) do
    build(:fabric, created_at: Time.zone.local(2026, 1, 5, 9, 30), updated_at: Time.zone.local(2026, 2, 7, 14, 15))
  end

  describe "#timestamps" do
    it "returns created and updated date" do
      expect(helper.timestamps(material)).to eq "Created January 05, 2026 09:30, Last updated February 07, 2026 14:15"
    end
  end
end
