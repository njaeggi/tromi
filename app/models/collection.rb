# frozen_string_literal: true

class Collection < ApplicationRecord
  has_many :products, dependent: :restrict_with_error

  validates :name, :code, presence: true
  validates :code, uniqueness: true

  def to_s = [edition, name].compact_blank.join(" ")
end
