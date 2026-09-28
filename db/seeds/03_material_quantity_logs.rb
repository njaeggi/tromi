# frozen_string_literal: true

require "active_support/testing/time_helpers"

user = User.first
Material.first
Material.second
Material.third

[
  60.days.ago,
  53.days.ago,
  50.days.ago,
  46.days.ago,
  40.days.ago,
  32.days.ago,
  30.days.ago,
  29.days.ago,
  24.days.ago,
  20.days.ago,
  13.days.ago,
  10.days.ago,
  1.day.ago
].each do |time|
  Material.find_each do |material|
    Material::QuantityLog.create!(
      material: material,
      quantity: rand(1..6),
      user: user,
      created_at: time
    )

    Material::QuantityLog.create!(
      material: material,
      quantity: rand(0.4..0.75),
      user: user,
      created_at: time
    )

    Material::QuantityLog.create!(
      material: material,
      quantity: rand(1.5..5.8),
      user: user,
      created_at: time
    )
  end
end
