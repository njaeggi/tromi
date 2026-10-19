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

ActiveRecord::Schema[8.1].define(version: 2026_10_19_102402) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "bill_of_materials", force: :cascade do |t|
    t.bigint "product_id", null: false
    t.bigint "material_id", null: false
    t.decimal "quantity", precision: 10, scale: 2, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "position", default: 0, null: false
    t.index ["material_id"], name: "index_bill_of_materials_on_material_id"
    t.index ["product_id", "material_id"], name: "index_bill_of_materials_on_product_id_and_material_id", unique: true
    t.index ["product_id", "position"], name: "index_bill_of_materials_on_product_id_and_position"
  end

  create_table "material_quantity_logs", force: :cascade do |t|
    t.bigint "material_id", null: false
    t.bigint "user_id", null: false
    t.decimal "quantity", precision: 10, scale: 2, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.decimal "total_cost", precision: 10, scale: 2, default: "0.0", null: false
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
    t.index ["sku"], name: "index_materials_on_sku", unique: true
    t.index ["type"], name: "index_materials_on_type"
  end

  create_table "products", force: :cascade do |t|
    t.string "name", null: false
    t.string "sku", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "sku_number"
    t.index ["sku"], name: "index_products_on_sku", unique: true
    t.index ["sku_number"], name: "index_products_on_sku_number", unique: true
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
    t.string "label_name"
    t.string "label_code"
    t.string "product_sku_pattern"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index "(true)", name: "index_settings_singleton", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.string "email_address", null: false
    t.string "password_digest", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
  end

  add_foreign_key "bill_of_materials", "materials"
  add_foreign_key "bill_of_materials", "products"
  add_foreign_key "material_quantity_logs", "materials"
  add_foreign_key "material_quantity_logs", "users"
  add_foreign_key "sessions", "users"
end
