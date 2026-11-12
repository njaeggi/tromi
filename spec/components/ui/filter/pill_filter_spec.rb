# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Filter::PillFilter do
  let(:options) { [["Fabric", "Material::Fabric"], ["Trim", "Material::Trim"]] }
  let(:value) { nil }
  let(:turbo_frame) { nil }

  subject(:html) do
    described_class.new(key: :type, options:, value:, turbo_frame:).render_in(view_context)
  end

  it "renders pills" do
    expect(page).to have_link("All", href: "/materials")
    expect(page).to have_element(:a, text: "All", aria: { current: "true" })

    expect(page).to have_link("Fabric", href: "/materials?type=Material%3A%3AFabric")
    expect(page).to have_link("Trim", href: "/materials?type=Material%3A%3ATrim")
  end

  context "with pill selected" do
    let(:value) { "Material::Fabric" }

    it "marks pill as current" do
      expect(page).to have_element(:a, text: "Fabric", aria: { current: true })
      expect(page).to have_no_element(:a, text: "All", aria: { current: true })
    end
  end

  context "with other params" do
    before do
      view_context.request.set_header("QUERY_STRING", "type=Material%3A%3ATrim&order=name&page=2")
    end

    it "keeps other params but resets page" do
      expect(page).to have_link("All", href: "/materials?order=name")
      expect(page).to have_link("Fabric", href: "/materials?order=name&type=Material%3A%3AFabric")
    end
  end
end
