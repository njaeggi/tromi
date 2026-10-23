# frozen_string_literal: true

Material::Fabric.create!(
  sku: "FABRIC-001",
  name: "Black Washed Denim",
  quantity: 180,
  unit_cost: 10.5,
  composition: "100% Wool",
  width: 150,
  weight: 465,
  manufacturer: "Pitti Raboni SRL",
  supplier: "Sylkre SRL",
  supplier_sku: "SYL-4P8L3",
  country_of_origin: "IT",
  moq: 100
)

Material::Fabric.create!(
  sku: "FABRIC-002",
  name: "Italian Cotton Denim",
  quantity: 150,
  unit_cost: 10.5,
  composition: "100% Cotton",
  width: 80,
  weight: 397,
  manufacturer: "Pitti Raboni SRL",
  supplier: "Sylkre SRL",
  supplier_sku: "SYL-6C2V9",
  country_of_origin: "IT",
  moq: 100
)

Material::Thread.create!(
  sku: "THREAD-001",
  name: "Silk Thread",
  quantity: 120,
  unit_cost: 41.25,
  composition: "100% Silk",
  weight: 40,
  manufacturer: "Pitti Raboni SRL",
  supplier: "Sylkre SRL",
  supplier_sku: "SYL-1J7Z5",
  country_of_origin: "IT",
  moq: 100
)

Material::Thread.create!(
  sku: "THREAD-002",
  name: "Waxed Linen Thread",
  quantity: 120,
  unit_cost: 41.25,
  composition: "100% Linen",
  weight: 20,
  manufacturer: "Pitti Raboni SRL",
  supplier: "Sylkre SRL",
  supplier_sku: "SYL-8R3K6",
  country_of_origin: "IT",
  moq: 100
)

Material::Ribbon.create!(
  sku: "RIBBON-001",
  name: "Cotton Twill Ribbon",
  quantity: 900,
  unit_cost: 3.70,
  composition: "100% Cotton",
  width: 3,
  manufacturer: "Pitti Raboni SRL",
  supplier: "Sylkre SRL",
  supplier_sku: "SYL-2N5Y7",
  country_of_origin: "IT",
  moq: 100
)

Material::Trim.create!(
  sku: "TRIM-001",
  name: "Corozo Button",
  quantity: 6000,
  unit_cost: 0.3,
  manufacturer: "Pitti Raboni SRL",
  supplier: "Sylkre SRL",
  supplier_sku: "SYL-7G4F1",
  country_of_origin: "IT",
  moq: 100
)
