# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_12_20_194337) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "bill_of_materials", force: :cascade do |t|
    t.bigint "product_id", null: false
    t.bigint "material_id", null: false
    t.decimal "quantity", precision: 10, scale: 2, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "position", default: 0, null: false
    t.string "care_label_name"
    t.boolean "exclude_from_care_label", default: false, null: false
    t.index ["material_id"], name: "index_bill_of_materials_on_material_id"
    t.index ["product_id", "material_id"], name: "index_bill_of_materials_on_product_id_and_material_id", unique: true
    t.index ["product_id", "position"], name: "index_bill_of_materials_on_product_id_and_position"
  end

  create_table "collections", force: :cascade do |t|
    t.string "name", null: false
    t.string "code", null: false
    t.string "edition"
    t.integer "products_count", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_collections_on_code", unique: true
  end

  create_table "material_quantity_logs", force: :cascade do |t|
    t.bigint "material_id", null: false
    t.bigint "user_id", null: false
    t.decimal "quantity", precision: 10, scale: 2, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.decimal "total_cost", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "stock_after", precision: 10, scale: 2, null: false
    t.index ["material_id", "created_at"], name: "index_material_quantity_logs_on_material_id_and_created_at"
    t.index ["user_id"], name: "index_material_quantity_logs_on_user_id"
  end

  create_table "materials", force: :cascade do |t|
    t.string "type", null: false
    t.string "name", null: false
    t.string "sku", null: false
    t.decimal "quantity", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "unit_cost", precision: 10, scale: 2, null: false
    t.decimal "width", precision: 6, scale: 2
    t.integer "weight"
    t.string "composition"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "manufacturer"
    t.string "supplier"
    t.string "supplier_sku"
    t.string "country_of_origin"
    t.integer "moq"
    t.integer "size"
    t.boolean "animal_origin", default: false, null: false
    t.index ["sku"], name: "index_materials_on_sku", unique: true
    t.index ["type"], name: "index_materials_on_type"
    t.check_constraint "country_of_origin::text ~ '^[A-Z]{2}$'::text", name: "materials_country_of_origin_check"
    t.check_constraint "moq > 0", name: "materials_moq_check"
    t.check_constraint "size > 0", name: "materials_size_check"
  end

  create_table "products", force: :cascade do |t|
    t.string "name", null: false
    t.string "sku", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "sku_number"
    t.string "manufacturing_country", null: false
    t.text "care_instructions"
    t.string "line", null: false
    t.bigint "collection_id", null: false
    t.index ["collection_id"], name: "index_products_on_collection_id"
    t.index ["sku"], name: "index_products_on_sku", unique: true
    t.index ["sku_number"], name: "index_products_on_sku_number", unique: true
    t.check_constraint "line::text = ANY (ARRAY['M'::character varying, 'W'::character varying, 'U'::character varying, 'K'::character varying, 'A'::character varying]::text[])", name: "products_line_check"
    t.check_constraint "manufacturing_country::text ~ '^[A-Z]{2}$'::text", name: "products_manufacturing_country_check"
  end

  create_table "sessions", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "ip_address"
    t.string "user_agent"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "settings", force: :cascade do |t|
    t.string "brand_name"
    t.string "brand_code"
    t.string "product_sku_pattern"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "brand_email"
    t.string "brand_legal_name"
    t.index "(true)", name: "index_settings_singleton", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.string "email_address", null: false
    t.string "password_digest", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "first_name", null: false
    t.string "last_name", null: false
    t.datetime "deactivated_at"
    t.datetime "last_sign_in_at"
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "bill_of_materials", "materials"
  add_foreign_key "bill_of_materials", "products"
  add_foreign_key "material_quantity_logs", "materials"
  add_foreign_key "material_quantity_logs", "users"
  add_foreign_key "products", "collections"
  add_foreign_key "sessions", "users"
end
