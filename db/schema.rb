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

ActiveRecord::Schema[8.0].define(version: 2025_10_11_184339) do
  create_table "accounts", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "kind", default: "checking", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_accounts_on_user_id"
  end

  create_table "purchases", force: :cascade do |t|
    t.integer "amount_cents"
    t.string "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.index ["user_id"], name: "index_purchases_on_user_id"
  end

  create_table "round_ups", force: :cascade do |t|
    t.integer "amount_cents"
    t.integer "purchase_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "transfer_id"
    t.integer "user_id"
    t.index ["purchase_id"], name: "index_round_ups_on_purchase_id"
    t.index ["transfer_id"], name: "index_round_ups_on_transfer_id"
    t.index ["user_id"], name: "index_round_ups_on_user_id"
  end

  create_table "transfers", force: :cascade do |t|
    t.integer "total_cents"
    t.datetime "triggered_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.index ["user_id"], name: "index_transfers_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", null: false
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  add_foreign_key "accounts", "users"
  add_foreign_key "purchases", "users"
  add_foreign_key "round_ups", "purchases"
  add_foreign_key "round_ups", "transfers"
  add_foreign_key "round_ups", "users"
  add_foreign_key "transfers", "users"
end
