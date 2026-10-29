# frozen_string_literal: true

require "rails_helper"

RSpec.describe Pdfs::Products::CareLabel do
  subject(:pdf) { described_class.new(build(:product), size: "M") }

  it "renders single 40x168mm page" do
    expect(page_count).to eq 1
    expect(page_size_in_mm).to eq [40, 168]
  end

  # TODO: Add specs for full care label after each segment has been implemented
end
