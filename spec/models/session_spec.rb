# frozen_string_literal: true

require "rails_helper"

RSpec.describe Session, type: :model do
  let(:user) { create(:user) }
  let!(:session) { user.sessions.create! }
  let!(:older_session) { user.sessions.create!(created_at: 31.days.ago) }

  describe "unexpired scope" do
    it "returns only sessions younger than 30 days" do
      expect(described_class.unexpired).to eq([session])
    end
  end

  describe "expired scope" do
    it "returns only sessions older than 30 days" do
      expect(described_class.expired).to eq([older_session])
    end
  end
end
