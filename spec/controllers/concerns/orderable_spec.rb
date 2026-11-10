# frozen_string_literal: true

require "rails_helper"

RSpec.describe Orderable, type: :controller do
  controller(ApplicationController) do
    include Orderable

    allow_unauthenticated_access

    orderable_by date: :created_at, material: { material: :name }, default: [:date, :desc]

    def index
      render json: ordered(Material::QuantityLog.includes(:material)).map { it.material.name }
    end
  end

  let(:names) { response.parsed_body }

  before do
    create(:material_quantity_log, material: create(:fabric, name: "Cotton"), created_at: 2.days.ago)
    create(:material_quantity_log, material: create(:fabric, name: "Wool"), created_at: 3.days.ago)
    create(:material_quantity_log, material: create(:fabric, name: "Linen"), created_at: 1.day.ago)
  end

  describe "#ordered" do
    it "orders by default" do
      get :index

      expect(names).to eq(["Linen", "Cotton", "Wool"])
    end

    it "orders by column" do
      get :index, params: { order: "date", order_direction: "asc" }

      expect(names).to eq(["Wool", "Cotton", "Linen"])
    end

    it "orders by association column" do
      get :index, params: { order: "material", order_direction: "desc" }

      expect(names).to eq(["Wool", "Linen", "Cotton"])
    end

    it "orders asc for unknown direction" do
      get :index, params: { order: "material", order_direction: "whotriestoorderlikethat??" }

      expect(names).to eq(["Cotton", "Linen", "Wool"])
    end

    it "orders by default for unknown column" do
      get :index, params: { order: "idkwhyyouwouldorderthisbecauseitdoesntexist", order_direction: "asc" }

      expect(names).to eq(["Linen", "Cotton", "Wool"])
    end
  end

  describe Orderable::CurrentOrder do
    let(:current_order) { described_class.new(key: :material, direction: "asc") }

    describe "#ordered_by?" do
      it "returns true for current column" do
        expect(current_order.ordered_by?(:material)).to be_truthy
      end

      it "returns false for other column" do
        expect(current_order.ordered_by?(:date)).to be_falsey
      end
    end

    describe "#next_direction" do
      it "returns descending for ascending column" do
        expect(current_order.next_direction(:material)).to eq("desc")
      end

      it "returns ascending for descending column" do
        expect(described_class.new(key: :material, direction: "desc").next_direction(:material)).to eq("asc")
      end

      it "returns ascending for other column" do
        expect(current_order.next_direction(:date)).to eq("asc")
      end
    end
  end
end
