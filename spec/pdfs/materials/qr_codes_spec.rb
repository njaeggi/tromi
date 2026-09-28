# frozen_string_literal: true

require "rails_helper"

RSpec.describe Pdfs::Materials::QrCodes do
  let(:fabric) { create(:fabric, sku: "FABRIC-123") }
  let(:ribbon) { create(:ribbon, sku: "RIBBON-456") }

  subject(:pdf) { described_class.new(materials) { |material| "https://someurl.com/#{material.id}" } }

  context "single material" do
    let(:materials) { [fabric] }

    it "renders name and sku" do
      expect(page_count).to eq 1
      expect(text_with_position).to eq [
        [73, 647, "Black Washed Denim"],
        [98, 631, "FABRIC-123"]
      ]
    end
  end

  context "multiple materials" do
    let(:materials) { [fabric, ribbon] }

    it "renders the next material in the second column" do
      expect(page_count).to eq 1
      expect(text_with_position).to eq [
        [73, 647, "Black Washed Denim"],
        [98, 631, "FABRIC-123"],
        [251, 647, "Cotton Twill Ribbon"],
        [271, 631, "RIBBON-456"]
      ]
    end
  end

  context "more than 12 materials" do
    let(:materials) { create_list(:trim, 13) }

    it "starts a new page after 12 qr labels" do
      expect(page_count).to eq 2
    end
  end
end
