# frozen_string_literal: true

black_denim = Material.find_by!(sku: "FABRIC-001")
cotton_denim = Material.find_by!(sku: "FABRIC-002")
silk_thread = Material.find_by!(sku: "THREAD-001")
linen_thread = Material.find_by!(sku: "THREAD-002")
twill_ribbon = Material.find_by!(sku: "RIBBON-001")
corozo_button = Material.find_by!(sku: "TRIM-001")

# rubocop:disable-next Metrics/BlockLength
Collection.find_each do |collection|
  jacket = Product.create!(
    sku: "#{collection.code}-PRODUCT-001",
    name: "Denim Jacket",
    line: "M",
    collection:,
    manufacturing_country: "CH",
    care_instructions: "Wash inside out\nWash with similar colours",
    washing: "machine_30_gentle",
    bleaching: "do_not_bleach",
    tumble_drying: "do_not_tumble_dry",
    ironing: "medium",
    professional_cleaning: "dry_clean_p"
  )
  BillOfMaterial.create!(product: jacket, material: black_denim, quantity: 2.5, position: 0)
  BillOfMaterial.create!(product: jacket, material: silk_thread, quantity: 0.2, position: 1)
  BillOfMaterial.create!(product: jacket, material: twill_ribbon, quantity: 0.5, position: 2)
  BillOfMaterial.create!(product: jacket, material: corozo_button, quantity: 8, position: 3)

  jeans = Product.create!(
    sku: "#{collection.code}-PRODUCT-002",
    name: "Denim Jeans",
    line: "W",
    collection:,
    manufacturing_country: "CH",
    care_instructions: "Wash inside out\nColour may transfer when new",
    washing: "machine_30",
    bleaching: "do_not_bleach",
    tumble_drying: "low_temperature",
    ironing: "medium",
    professional_cleaning: "dry_clean_p"
  )
  BillOfMaterial.create!(product: jeans, material: black_denim, quantity: 1.5, position: 0)
  BillOfMaterial.create!(product: jeans, material: silk_thread, quantity: 0.1, position: 1)
  BillOfMaterial.create!(product: jeans, material: corozo_button, quantity: 1, position: 2)

  shirt = Product.create!(
    sku: "#{collection.code}-PRODUCT-003",
    name: "Cotton Denim Shirt",
    line: "M",
    collection:,
    manufacturing_country: "CH",
    care_instructions: "Wash inside out",
    washing: "machine_40",
    bleaching: "non_chlorine_only",
    tumble_drying: "low_temperature",
    ironing: "high",
    professional_cleaning: "wet_clean"
  )
  BillOfMaterial.create!(product: shirt, material: cotton_denim, quantity: 1.8, position: 0)
  BillOfMaterial.create!(product: shirt, material: linen_thread, quantity: 0.15, position: 1)
  BillOfMaterial.create!(product: shirt, material: corozo_button, quantity: 7, position: 2)

  bag = Product.create!(
    sku: "#{collection.code}-PRODUCT-004",
    name: "Denim Tote Bag",
    line: "A",
    collection:,
    manufacturing_country: "CH",
    care_instructions: "Wash inside out",
    washing: "hand_wash",
    bleaching: "do_not_bleach",
    tumble_drying: "do_not_tumble_dry",
    ironing: "low",
    professional_cleaning: "do_not_dry_clean"
  )
  BillOfMaterial.create!(product: bag, material: cotton_denim, quantity: 0.8, position: 0)
  BillOfMaterial.create!(product: bag, material: linen_thread, quantity: 0.1, position: 1)
  BillOfMaterial.create!(product: bag, material: twill_ribbon, quantity: 1.2, position: 2)
end
