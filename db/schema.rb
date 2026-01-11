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

ActiveRecord::Schema[8.1].define(version: 2026_01_10_084625) do
  create_table "addresses", force: :cascade do |t|
    t.string "city"
    t.string "country_code"
    t.datetime "created_at", null: false
    t.string "name"
    t.string "postal_code"
    t.string "street"
    t.datetime "updated_at", null: false
  end

  create_table "companies", force: :cascade do |t|
    t.integer "address_id"
    t.datetime "created_at", null: false
    t.string "email"
    t.string "name"
    t.string "phone"
    t.string "sepa_bic"
    t.string "sepa_iban"
    t.datetime "updated_at", null: false
    t.string "vat_id"
  end

  create_table "invoice_items", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "invoice_id"
    t.integer "item_count"
    t.text "item_description"
    t.string "item_description_short"
    t.string "item_id"
    t.integer "order_no"
    t.string "unit"
    t.decimal "unit_price"
    t.datetime "updated_at", null: false
    t.decimal "vat_rate"
  end

  create_table "invoices", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "currency"
    t.datetime "date_due"
    t.text "description"
    t.string "invoice_id"
    t.integer "recipient_address_id"
    t.integer "seller_address_id"
    t.boolean "status_payed"
    t.boolean "status_sent"
    t.string "terms"
    t.datetime "updated_at", null: false
  end
end
