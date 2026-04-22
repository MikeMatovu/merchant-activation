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

ActiveRecord::Schema[8.1].define(version: 2026_04_22_133249) do
  create_table "activation_steps", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.integer "position"
    t.boolean "required"
    t.string "title"
    t.datetime "updated_at", null: false
  end

  create_table "merchant_steps", force: :cascade do |t|
    t.integer "activation_step_id", null: false
    t.datetime "completed_at"
    t.datetime "created_at", null: false
    t.integer "merchant_id", null: false
    t.string "status", default: "pending", null: false
    t.boolean "stuck", default: false, null: false
    t.string "stuck_note"
    t.datetime "updated_at", null: false
    t.index ["activation_step_id"], name: "index_merchant_steps_on_activation_step_id"
    t.index ["merchant_id"], name: "index_merchant_steps_on_merchant_id"
  end

  create_table "merchants", force: :cascade do |t|
    t.string "business_name"
    t.datetime "created_at", null: false
    t.string "email"
    t.string "name"
    t.datetime "onboarded_at"
    t.string "token"
    t.datetime "updated_at", null: false
    t.index ["token"], name: "index_merchants_on_token", unique: true
  end

  add_foreign_key "merchant_steps", "activation_steps"
  add_foreign_key "merchant_steps", "merchants"
end
