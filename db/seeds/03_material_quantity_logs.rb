# frozen_string_literal: true

TRANSACTION_COUNT = 6000
QUANTITIES = [0.5, 1, 2].freeze

user = User.first
materials = Material.all.to_a

TRANSACTION_COUNT.times do
  Material::QuantityLog.create!(
    material: materials.sample,
    quantity: QUANTITIES.sample,
    user: user,
    created_at: rand(5.years.ago..Time.current)
  )
end
