# frozen_string_literal: true

User.create!(email_address: "test@tromi.local", first_name: "Tony", last_name: "Tromi") do |user|
  user.password = "password123456789"
end
