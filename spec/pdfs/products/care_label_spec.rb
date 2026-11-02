# frozen_string_literal: true

require "rails_helper"

RSpec.describe Pdfs::Products::CareLabel do
  subject(:pdf) { described_class.new(build(:product), size: "M", front_orientation:, back_orientation:) }

  let(:front_orientation) { :normal }
  let(:back_orientation) { :normal }

  it "renders single 40x248mm page" do
    expect(page_count).to eq 1
    expect(page_size_in_mm).to eq [40, 248]
  end

  context "both sides normal" do
    let(:front_orientation) { :normal }
    let(:back_orientation) { :normal }

    it "renders no rotation" do
      expect(rotations).to eq []
    end
  end

  context "front side flipped" do
    let(:front_orientation) { :flipped }
    let(:back_orientation) { :normal }

    it "rotates front around its center" do
      expect(rotations).to eq [[180, 57, 210]]
    end
  end

  context "back side flipped" do
    let(:front_orientation) { :normal }
    let(:back_orientation) { :flipped }

    it "rotates back around its center" do
      expect(rotations).to eq [[180, 57, 493]]
    end
  end

  context "both sides flipped" do
    let(:front_orientation) { :flipped }
    let(:back_orientation) { :flipped }

    it "rotates both around their centers" do
      expect(rotations).to eq [[180, 57, 493], [180, 57, 210]]
    end
  end
end
