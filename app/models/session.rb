# frozen_string_literal: true

class Session < ApplicationRecord
  LIFETIME = 30.days

  belongs_to :user

  scope :unexpired, -> { where(created_at: LIFETIME.ago..) }
  scope :expired, -> { where(created_at: ...LIFETIME.ago) }
end
