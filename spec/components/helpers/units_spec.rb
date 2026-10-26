# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Helpers::Units do
  def render_template(&)
    component = Class.new(Components::Base)
    component.define_method(:view_template, &)
    component.new.render_in(view_context)
  end

  describe "#value_with_unit" do
    context "with unit" do
      subject(:html) { render_template { value_with_unit(150.50, :gsm) } }

      it "renders value and unit" do
        expect(page).to have_text("150.5 g/m²", exact: true)
        expect(page).to have_selector("span.text-muted", exact_text: "g/m²")
      end
    end

    context "without unit" do
      subject(:html) { render_template { value_with_unit(150, nil) } }

      it "renders value only" do
        expect(page).to have_text("150", exact: true)
        expect(page).to have_no_selector("span")
      end
    end
  end

  describe "#currency_per_unit" do
    context "with unit" do
      subject(:html) { render_template { currency_per_unit(14.75, :meter) } }

      it "renders currency and unit" do
        expect(page).to have_text("CHF 14.75 /m", exact: true)
        expect(page).to have_selector("span.text-muted", exact_text: "/m")
      end
    end

    context "without unit" do
      subject(:html) { render_template { currency_per_unit(14.75, nil) } }

      it "renders currency only" do
        expect(page).to have_text("CHF 14.75", exact: true)
        expect(page).to have_no_selector("span")
      end
    end
  end
end
