# frozen_string_literal: true

require "rails_helper"

RSpec.describe Pdfs::Base do
  let(:pdf_class) do
    Class.new(Pdfs::Base) do
      def pdf_template
        text "Grüner Loden – Лён ✓"
      end
    end
  end

  subject(:pdf) { pdf_class.new }

  it "renders pdf as A4" do
    expect(page_size_in_mm).to eq [210, 297]
  end

  it "starts text at default margin" do
    expect(text_with_position).to eq [
      [36, 797, "Grüner Loden – ??? ?"]
    ]
  end

  it "replaces all unsupported characters" do
    expect(pdf_text).to eq "Grüner Loden – ??? ?"
  end

  it "raises without pdf template" do
    expect { Class.new(Pdfs::Base).new.render }.to raise_error(NotImplementedError)
  end
end
