# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::DonutChart do
  subject(:html) do
    chart = described_class.new(
      records,
      value: :total,
      center_label: "Total",
      center_value: "CHF 100",
      other_label: "Other"
    )
    chart.render_in(view_context) do |donut|
      donut.column("Name") { it.name }
      donut.column("Cost", class: "text-right") { "CHF #{it.total}" }
    end
  end

  let(:record) { Data.define(:name, :total) }
  let(:records) { [record.new("Denim", 50), record.new("Thread", 30), record.new("Button", 20)] }

  it "renders segments" do
    expect(page).to have_element(
      :circle,
      "stroke-dasharray": "49.5 100",
      "stroke-dashoffset": "-0.0",
      class: "text-secondary",
      style: "animation-delay: 0ms"
    )
    expect(page).to have_element(
      :circle,
      "stroke-dasharray": "29.5 100",
      "stroke-dashoffset": "-50.0",
      class: "text-secondary/80",
      style: "animation-delay: 120ms"
    )
    expect(page).to have_element(
      :circle,
      "stroke-dasharray": "19.5 100",
      "stroke-dashoffset": "-80.0",
      class: "text-secondary/65",
      style: "animation-delay: 240ms"
    )
    expect(page).to have_selector("g text", exact_text: "50%")
    expect(page).to have_selector("g text", exact_text: "30%")
    expect(page).to have_selector("g text", exact_text: "20%")
  end

  it "renders center" do
    expect(page).to have_selector("span", exact_text: "Total")
    expect(page).to have_selector("span", exact_text: "CHF 100")
  end

  it "renders legend ordered by share" do
    expect(html).to match(/Denim.*Thread.*Button/m)
  end

  context "with more records than colors" do
    let(:records) { [record.new("Denim", 50)] * 6 }

    it "merges remaining records into other segment" do
      expect(page).to have_element(:circle, "stroke-dasharray": "32.83 100")
      expect(page).to have_selector("g text", exact_text: "Other 33%")
    end
  end

  context "without records" do
    let(:records) { [] }

    it "renders placeholder ring" do
      expect(page).to have_element(:circle, count: 1)
    end
  end
end
