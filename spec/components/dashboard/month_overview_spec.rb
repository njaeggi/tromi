# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Dashboard::MonthOverview do
  subject(:html) { described_class.new(month_cost: 42.5.to_d).render_in(view_context) }

  it "renders month cost" do
    expect(page).to have_content("Consumption")
    expect(page).to have_content("CHF 42.50")
  end
end
