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

Material::Button.create!(
  sku: "BUTTON-001",
  name: "Corozo Button",
  quantity: 6000,
  unit_cost: 0.3,
  composition: "100% Corozo",
  width: 24,
  manufacturer: "Pitti Raboni SRL",
  supplier: "Sylkre SRL",
  supplier_sku: "SYL-1J7Z5",
  country_of_origin: "IT",
  moq: 100
)

Material::Button.create!(
  sku: "BUTTON-002",
  name: "Horn Button",
  quantity: 2000,
  unit_cost: 0.85,
  composition: "100% Horn",
  width: 18,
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
  name: "Brass Zipper",
  quantity: 500,
  unit_cost: 10.2,
  manufacturer: "Pitti Raboni SRL",
  supplier: "Sylkre SRL",
  supplier_sku: "SYL-7G4F1",
  country_of_origin: "IT",
  moq: 100
)
