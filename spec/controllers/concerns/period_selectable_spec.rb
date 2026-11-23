# frozen_string_literal: true

require "rails_helper"

RSpec.describe PeriodSelectable, type: :controller do
  controller(ApplicationController) do
    include PeriodSelectable

    allow_unauthenticated_access

    def index
      render json: { year: selected_year, month: selected_month }
    end
  end

  let(:period) { response.parsed_body }

  describe "#selected_year" do
    it "returns requested year" do
      get :index, params: { year: "2025" }

      expect(period["year"]).to eq(2025)
    end

    it "returns nil without param" do
      get :index

      expect(period["year"]).to be_nil
    end

    it "returns nil for invalid value" do
      get :index, params: { year: "abc" }

      expect(period["year"]).to be_nil
    end
  end

  describe "#selected_month" do
    it "returns requested month" do
      get :index, params: { month: "03" }

      expect(period["month"]).to eq(3)
    end

    it "returns nil without param" do
      get :index

      expect(period["month"]).to be_nil
    end

    it "returns nil for out of range value" do
      get :index, params: { month: "13" }

      expect(period["month"]).to be_nil
    end
  end
end
