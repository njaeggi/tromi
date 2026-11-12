# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Filter do
  let(:filter_class) do
    Class.new(described_class) do
      def render_input
        span { "Some super cool filter wow" }
      end
    end
  end

  subject(:html) { filter_class.new(key: :type, value: "Fabric", **options).render_in(view_context) }

  let(:options) { {} }

  it "renders input without label" do
    expect(page).to have_no_selector("p")
    expect(page).to have_text("Some super cool filter wow")
  end

  context "with label" do
    let(:options) { { label: "Filter me or something like that" } }

    it "renders label" do
      expect(page).to have_selector("p", exact_text: "Filter me or something like that")
    end
  end

  context "without input" do
    let(:filter_class) { Class.new(described_class) }

    it "raises error" do
      expect { html }.to raise_error(NotImplementedError)
    end
  end
end
