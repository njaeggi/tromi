# frozen_string_literal: true

FactoryBot.define do
  factory :collection do
    name { "Larry" }
    sequence(:code) { "SS#{it}" }
    edition { "Fall/Winter 2019" }
  end
end
