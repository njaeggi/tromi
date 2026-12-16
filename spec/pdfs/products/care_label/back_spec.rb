# frozen_string_literal: true

require "rails_helper"

RSpec.describe Pdfs::Products::CareLabel::Back do
  subject(:pdf) { document }

  let(:document) { Prawn::Document.new(page_size: [40.mm, 200.mm], margin: 4.mm) }
  let(:back) { described_class.new(document, product) }
  let(:product) do
    build(:product, bill_of_materials: [
            build(:bill_of_material, material: build(:fabric, animal_origin: true)),
            build(:bill_of_material)
          ])
  end

  it "draws back section with min height" do
    expect(to_mm(back.height)).to eq 80
    expect(text_with_position).to eq [
      [11, 551, "BLACK"],
      [11, 544, "WASHED"],
      [11, 537, "DENIM*"],
      [67, 551, "100% WOOL"],
      [11, 527, "BLACK"],
      [11, 520, "WASHED"],
      [11, 513, "DENIM"],
      [67, 527, "100% WOOL"],
      [11, 494, "* CONTAINS NON-TEXTILE"],
      [11, 487, "PARTS OF ANIMAL ORIGIN"],
      [26, 458, "WASH INSIDE OUT"],
      [22, 449, "WASH WITH SIMILAR"],
      [40, 439, "COLOURS"]
    ]
  end

  it "does not draw care instructions if not present" do
    product.care_instructions = nil
    back.pdf_template

    expect(pdf_text).to eq "BLACK\nWASHED\nDENIM*\n100% WOOL\nBLACK\nWASHED\nDENIM\n100% WOOL\n" \
                           "* CONTAINS NON-TEXTILE\nPARTS OF ANIMAL ORIGIN"
  end

  it "draws care label name instead of material name" do
    product.bill_of_materials.first.care_label_name = "Lining"
    back.pdf_template

    expect(pdf_text).to eq "LINING*\n100% WOOL\nBLACK\nWASHED\nDENIM\n100% WOOL\n" \
                           "* CONTAINS NON-TEXTILE\nPARTS OF ANIMAL ORIGIN\n" \
                           "WASH INSIDE OUT\nWASH WITH SIMILAR\nCOLOURS"
  end

  it "draws material name if care label name is blank" do
    product.bill_of_materials.first.care_label_name = ""
    back.pdf_template

    expect(pdf_text).to eq "BLACK\nWASHED\nDENIM*\n100% WOOL\nBLACK\nWASHED\nDENIM\n100% WOOL\n" \
                           "* CONTAINS NON-TEXTILE\nPARTS OF ANIMAL ORIGIN\n" \
                           "WASH INSIDE OUT\nWASH WITH SIMILAR\nCOLOURS"
  end

  it "does not draw materials excluded from care label" do
    product.bill_of_materials.first.exclude_from_care_label = true
    back.pdf_template

    expect(pdf_text).to eq "BLACK\nWASHED\nDENIM\n100% WOOL\nWASH INSIDE OUT\nWASH WITH SIMILAR\nCOLOURS"
  end

  it "grows in height if material list becomes super long" do
    product.bill_of_materials = build_list(:bill_of_material, 8)

    expect(to_mm(back.height)).to eq 85.1
    expect(text_with_position).to eq [
      [11, 551, "BLACK"],
      [11, 544, "WASHED"],
      [11, 537, "DENIM"],
      [67, 551, "100% WOOL"],
      [11, 527, "BLACK"],
      [11, 520, "WASHED"],
      [11, 513, "DENIM"],
      [67, 527, "100% WOOL"],
      [11, 503, "BLACK"],
      [11, 496, "WASHED"],
      [11, 488, "DENIM"],
      [67, 503, "100% WOOL"],
      [11, 479, "BLACK"],
      [11, 471, "WASHED"],
      [11, 464, "DENIM"],
      [67, 479, "100% WOOL"],
      [11, 454, "BLACK"],
      [11, 447, "WASHED"],
      [11, 440, "DENIM"],
      [67, 454, "100% WOOL"],
      [11, 430, "BLACK"],
      [11, 423, "WASHED"],
      [11, 416, "DENIM"],
      [67, 430, "100% WOOL"],
      [11, 406, "BLACK"],
      [11, 399, "WASHED"],
      [11, 391, "DENIM"],
      [67, 406, "100% WOOL"],
      [11, 382, "BLACK"],
      [11, 374, "WASHED"],
      [11, 367, "DENIM"],
      [67, 382, "100% WOOL"],
      [26, 337, "WASH INSIDE OUT"],
      [22, 328, "WASH WITH SIMILAR"],
      [40, 319, "COLOURS"]
    ]
  end

  it "grows in height if care instructions are super long" do
    product.care_instructions = "Wash at 30°C gentle cycle\nWash inside out\nWash with similar colours\n" \
                                "Wash separately\nRemove leather straps for washing\nDo not soak\n" \
                                "Do not wring\nDo not bleach\nTumble dry low\nIron on medium\n" \
                                "Do not iron print\nDo not dry clean"

    expect(to_mm(back.height)).to eq 81.4
    expect(text_with_position).to eq [
      [11, 551, "BLACK"],
      [11, 544, "WASHED"],
      [11, 537, "DENIM*"],
      [67, 551, "100% WOOL"],
      [11, 527, "BLACK"],
      [11, 520, "WASHED"],
      [11, 513, "DENIM"],
      [67, 527, "100% WOOL"],
      [11, 494, "* CONTAINS NON-TEXTILE"],
      [11, 487, "PARTS OF ANIMAL ORIGIN"],
      [18, 458, "WASH AT 30°C GENTLE"],
      [46, 449, "CYCLE"],
      [26, 439, "WASH INSIDE OUT"],
      [22, 430, "WASH WITH SIMILAR"],
      [40, 421, "COLOURS"],
      [24, 412, "WASH SEPARATELY"],
      [11, 403, "REMOVE LEATHER STRAPS"],
      [33, 394, "FOR WASHING"],
      [33, 385, "DO NOT SOAK"],
      [31, 375, "DO NOT WRING"],
      [29, 366, "DO NOT BLEACH"],
      [26, 357, "TUMBLE DRY LOW"],
      [28, 348, "IRON ON MEDIUM"],
      [23, 339, "DO NOT IRON PRINT"],
      [23, 330, "DO NOT DRY CLEAN"]
    ]
  end
end
