# frozen_string_literal: true

User.create!(email_address: "test@tromi.local") do |user|
  user.password = "password123456789"
end
