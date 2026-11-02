# frozen_string_literal: true

require "rails_helper"

RSpec.describe Pdfs::Products::CareLabel::Front do
  subject(:pdf) { described_class.new(document, product, size: "M", height:) }

  let(:document) { Prawn::Document.new(page_size: [40.mm, 200.mm], margin: 4.mm) }
  let(:product) { build(:product, sku: "PRODUCT-1") }
  let(:height) { described_class::MIN_HEIGHT }

  before { create(:setting, brand_logo: nil) }

  it "renders care label front" do
    expect(text_with_position).to eq [
      [15, 497, "FALL/WINTER"],
      [45, 487, "2019"],
      [40, 475, "“LARRY”"],
      [34, 408, "SIZE M"],
      [39, 390, "MADE IN"],
      [27, 382, "SWITZERLAND"],
      [36, 366, "PRODUCT-1"],
      [46, 342, "TROMI"],
      [36, 335, "info@tromi.ch"]
    ]
  end

  context "with height above minimum" do
    let(:height) { 120.mm }

    it "adjusts height without distorting sections" do
      expect(text_with_position).to eq [
        [15, 440, "FALL/WINTER"],
        [45, 430, "2019"],
        [40, 418, "“LARRY”"],
        [34, 294, "SIZE M"],
        [39, 277, "MADE IN"],
        [27, 269, "SWITZERLAND"],
        [36, 253, "PRODUCT-1"],
        [46, 229, "TROMI"],
        [36, 222, "info@tromi.ch"]
      ]
    end
  end

  context "with interlaced logo" do
    before do
      Setting.instance.update!(brand_logo: Rack::Test::UploadedFile.new(file_fixture("logo.png"), "image/png"))
    end

    it "renders logo" do
      expect(image_count).to eq 1
    end
  end

  it "does not render collection edition if not present" do
    product.collection.edition = nil

    expect(pdf_text).not_to include("FALL/WINTER")
  end

  it "does not render legal section if legals are not set in settings" do
    Setting.instance.update!(brand_legal_name: nil, brand_email: nil)

    expect(pdf_text).not_to include("TROMI")
    expect(pdf_text).not_to include("info@tromi.ch")
  end
end
