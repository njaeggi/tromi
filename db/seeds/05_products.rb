# frozen_string_literal: true

black_denim = Material.find_by!(sku: "FABRIC-001")
cotton_denim = Material.find_by!(sku: "FABRIC-002")
corozo_button = Material.find_by!(sku: "BUTTON-001")
horn_button = Material.find_by!(sku: "BUTTON-002")
twill_ribbon = Material.find_by!(sku: "RIBBON-001")
brass_zipper = Material.find_by!(sku: "TRIM-001")

# rubocop:disable-next Metrics/BlockLength
Collection.find_each do |collection|
  jacket = Product.create!(
    sku: "#{collection.code}-PRODUCT-001",
    name: "Denim Jacket",
    line: "M",
    collection:,
    manufacturing_country: "CH",
    care_instructions: "Wash inside out\nWash with similar colours"
  )
  BillOfMaterial.create!(product: jacket, material: black_denim, quantity: 2.5, position: 0)
  BillOfMaterial.create!(product: jacket, material: twill_ribbon, quantity: 0.5, position: 1)
  BillOfMaterial.create!(product: jacket, material: corozo_button, quantity: 8, position: 2)

  jeans = Product.create!(
    sku: "#{collection.code}-PRODUCT-002",
    name: "Denim Jeans",
    line: "W",
    collection:,
    manufacturing_country: "CH",
    care_instructions: "Wash inside out\nColour may transfer when new"
  )
  BillOfMaterial.create!(product: jeans, material: black_denim, quantity: 1.5, position: 0)
  BillOfMaterial.create!(product: jeans, material: brass_zipper, quantity: 1, position: 1)
  BillOfMaterial.create!(product: jeans, material: corozo_button, quantity: 1, position: 2)

  shirt = Product.create!(
    sku: "#{collection.code}-PRODUCT-003",
    name: "Cotton Denim Shirt",
    line: "M",
    collection:,
    manufacturing_country: "CH",
    care_instructions: "Wash inside out"
  )
  BillOfMaterial.create!(product: shirt, material: cotton_denim, quantity: 1.8, position: 0)
  BillOfMaterial.create!(product: shirt, material: horn_button, quantity: 7, position: 1)

  bag = Product.create!(
    sku: "#{collection.code}-PRODUCT-004",
    name: "Denim Tote Bag",
    line: "A",
    collection:,
    manufacturing_country: "CH",
    care_instructions: "Wash inside out"
  )
  BillOfMaterial.create!(product: bag, material: cotton_denim, quantity: 0.8, position: 0)
  BillOfMaterial.create!(product: bag, material: twill_ribbon, quantity: 1.2, position: 1)
end
