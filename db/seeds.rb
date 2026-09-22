User.find_or_create_by!(email_address: "test@tromi.local") do |user|
  user.password = "password123"
end
