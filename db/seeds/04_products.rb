# frozen_string_literal: true

black_denim = Material.find_by!(sku: "FABRIC-001")
cotton_denim = Material.find_by!(sku: "FABRIC-002")
silk_thread = Material.find_by!(sku: "THREAD-001")
linen_thread = Material.find_by!(sku: "THREAD-002")
twill_ribbon = Material.find_by!(sku: "RIBBON-001")
corozo_button = Material.find_by!(sku: "TRIM-001")

jacket = Product.create!(sku: "PRODUCT-001", name: "Denim Jacket")
BillOfMaterial.create!(product: jacket, material: black_denim, quantity: 2.5, position: 0)
BillOfMaterial.create!(product: jacket, material: silk_thread, quantity: 0.2, position: 1)
BillOfMaterial.create!(product: jacket, material: twill_ribbon, quantity: 0.5, position: 2)
BillOfMaterial.create!(product: jacket, material: corozo_button, quantity: 8, position: 3)

jeans = Product.create!(sku: "PRODUCT-002", name: "Denim Jeans")
BillOfMaterial.create!(product: jeans, material: black_denim, quantity: 1.5, position: 0)
BillOfMaterial.create!(product: jeans, material: silk_thread, quantity: 0.1, position: 1)
BillOfMaterial.create!(product: jeans, material: corozo_button, quantity: 1, position: 2)

shirt = Product.create!(sku: "PRODUCT-003", name: "Cotton Denim Shirt")
BillOfMaterial.create!(product: shirt, material: cotton_denim, quantity: 1.8, position: 0)
BillOfMaterial.create!(product: shirt, material: linen_thread, quantity: 0.15, position: 1)
BillOfMaterial.create!(product: shirt, material: corozo_button, quantity: 7, position: 2)

bag = Product.create!(sku: "PRODUCT-004", name: "Denim Tote Bag")
BillOfMaterial.create!(product: bag, material: cotton_denim, quantity: 0.8, position: 0)
BillOfMaterial.create!(product: bag, material: linen_thread, quantity: 0.1, position: 1)
BillOfMaterial.create!(product: bag, material: twill_ribbon, quantity: 1.2, position: 2)
