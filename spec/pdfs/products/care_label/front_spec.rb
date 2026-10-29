# frozen_string_literal: true

require "rails_helper"

RSpec.describe Pdfs::Products::CareLabel::Front do
  subject(:pdf) { described_class.new(document, product, size: "M", height:) }

  let(:document) { Prawn::Document.new(page_size: [40.mm, 200.mm], margin: 4.mm) }
  let(:product) { build(:product, sku: "PRODUCT-1") }
  let(:height) { described_class::MIN_HEIGHT }

  it "renders care label front" do
    expect(text_with_position).to eq [
      [15, 494, "FALL/WINTER"],
      [45, 484, "2019"],
      [40, 472, "“LARRY”"],
      [34, 402, "SIZE M"],
      [39, 385, "MADE IN"],
      [27, 377, "SWITZERLAND"],
      [36, 360, "PRODUCT-1"]
    ]
  end

  context "with height above minimum" do
    let(:height) { 120.mm }

    it "adjusts height without distorting sections" do
      expect(text_with_position).to eq [
        [15, 423, "FALL/WINTER"],
        [45, 413, "2019"],
        [40, 401, "“LARRY”"],
        [34, 260, "SIZE M"],
        [39, 243, "MADE IN"],
        [27, 235, "SWITZERLAND"],
        [36, 219, "PRODUCT-1"]
      ]
    end
  end

  it "does not render collection edition if not present" do
    product.collection.edition = nil

    expect(pdf_text).not_to include("FALL/WINTER")
  end
end
