# frozen_string_literal: true

User.create!(email_address: "test@tromi.local", first_name: "Tony", last_name: "Tromi") do |user|
  user.password = "password123456789"
end

["Tim", "Tina", "Tessa", "Tara", "Theo"].each do |first_name|
  User.create!(
    email_address: "#{first_name.downcase}@tromi.local",
    first_name:,
    last_name: "Tromi",
    last_sign_in_at: 1.day.ago
  ) do |user|
    user.password = "password123456789"
  end
end
