# frozen_string_literal: true

require "rails_helper"

RSpec.describe DeleteExpiredSessionsJob, type: :job do
  describe "#perform" do
    let(:user) { create(:user) }
    let!(:session) { user.sessions.create! }
    let!(:expired_session) { user.sessions.create!(created_at: 31.days.ago) }

    it "deletes expired sessions" do
      expect { described_class.perform_now }.to change(Session, :all)
        .from([session, expired_session])
        .to([session])
    end
  end
end
