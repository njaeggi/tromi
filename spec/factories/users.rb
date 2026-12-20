# frozen_string_literal: true

FactoryBot.define do
  factory :user do
    first_name { "Tony" }
    last_name { "Tromi" }
    sequence(:email_address) { |n| "user#{n}@example.com" }
    password { "password123456789" }
    password_confirmation { "password123456789" }
    last_sign_in_at { Time.zone.local(2026, 12, 20, 14, 30) }
  end
end
