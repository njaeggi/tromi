# frozen_string_literal: true

class Setting < ApplicationRecord
  # Blank settings should be nil and not empty strings
  # A setting is either defined or not present
  normalizes(*attribute_names.select { type_for_attribute(it).type == :string }, with: lambda { |value|
    value.presence
  })

  def self.instance = take || create_or_find_by!({})
end
