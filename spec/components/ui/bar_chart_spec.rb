# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::BarChart do
  subject(:html) do
    described_class.new(
      x_axis: ["Jan", "Feb", "Mar"],
      y_axis: { 0 => "0 pcs", 50 => "50 pcs", 100 => "100 pcs", 150 => "150 pcs" },
      data: [120, 0, 60],
      links: ["/jan", "/feb", "/mar"],
      selected: 1,
      turbo_frame: "details"
    ).render_in(view_context)
  end

  it "renders x axis labels in order" do
    expect(page).to have_selector("span", exact_text: "Jan")
    expect(page).to have_selector("span", exact_text: "Feb")
    expect(page).to have_selector("span", exact_text: "Mar")
    expect(html).to match(/Jan.*Feb.*Mar/m)
  end

  it "renders y axis points" do
    expect(page).to have_element(:span, exact_text: "0 pcs", style: "bottom: 0.0%")
    expect(page).to have_element(:span, exact_text: "50 pcs", style: "bottom: 33.33%")
    expect(page).to have_element(:span, exact_text: "100 pcs", style: "bottom: 66.67%")
    expect(page).to have_element(:span, exact_text: "150 pcs", style: "bottom: 100.0%")
  end

  it "renders bars relative to highest point with staggering animation" do
    expect(page).to have_element(:div, style: "height: 80.0%", exact_text: "120")
    expect(page).to have_element(:div, style: "height: 0.0%", exact_text: "0")
    expect(page).to have_element(:div, style: "height: 40.0%", exact_text: "60")
    expect(page).to have_element(:a, style: "--bar-delay: 0ms", exact_text: "120")
    expect(page).to have_element(:a, style: "--bar-delay: 60ms", exact_text: "0")
    expect(page).to have_element(:a, style: "--bar-delay: 120ms", exact_text: "60")
  end

  it "renders bars as links into turbo frame" do
    expect(page).to have_element(:a, href: "/jan",
                                     exact_text: "120",
                                     data: { turbo_frame: "details", turbo_action: "advance" })
    expect(page).to have_element(:a, href: "/feb",
                                     exact_text: "0",
                                     data: { turbo_frame: "details", turbo_action: "advance" })
    expect(page).to have_element(:a, href: "/mar",
                                     exact_text: "60",
                                     data: { turbo_frame: "details", turbo_action: "advance" })
  end

  it "marks selected bar" do
    expect(page).to have_element(:div, data: { controller: "current" })
    expect(page).to have_element(:a, href: "/feb",
                                     aria: { current: "true" },
                                     data: { current_target: "item", action: "current#select" })
  end
end
