# frozen_string_literal: true

require "rails_helper"

RSpec.describe Filterable, type: :controller do
  controller(ApplicationController) do
    include Filterable

    allow_unauthenticated_access

    filterable_by type: Filterable::Choice.new(Material::TYPES)

    def index
      render json: filtered(Material.order(:name)).map(&:name)
    end
  end

  let(:entries) { response.parsed_body }

  before do
    create(:fabric, name: "Cotton")
    create(:fabric, name: "Wool")
    create(:trim, name: "Zipper")
  end

  describe "#filtered" do
    it "returns all records without filter" do
      get :index

      expect(entries).to eq(["Cotton", "Wool", "Zipper"])
    end

    it "filters by choice" do
      get :index, params: { type: "Material::Fabric" }

      expect(entries).to eq(["Cotton", "Wool"])
    end

    it "ignores unknown choice" do
      get :index, params: { type: "Material::Idkwhomadethatupbutstopqueryingrandomstuff" }

      expect(entries).to eq(["Cotton", "Wool", "Zipper"])
    end
  end

  describe Filterable::Choice do
    let(:choice) { described_class.new(["Material::Fabric", "Material::Trim"]) }

    describe "#value" do
      it "returns matching choice" do
        expect(choice.value("Material::Trim")).to eq "Material::Trim"
      end

      it "returns nil for unknown choice" do
        expect(choice.value("Material::Unicorn")).to be_nil
      end

      it "returns nil for empty param" do
        expect(choice.value("")).to be_nil
      end
    end
  end
end
