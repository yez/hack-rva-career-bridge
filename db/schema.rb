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

ActiveRecord::Schema[8.1].define(version: 2026_03_28_120000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "career_resources", force: :cascade do |t|
    t.bigint "career_id", null: false
    t.datetime "created_at", null: false
    t.jsonb "details", default: {}
    t.string "name"
    t.string "resource_type"
    t.datetime "updated_at", null: false
    t.index ["career_id"], name: "index_career_resources_on_career_id"
  end

  create_table "careers", force: :cascade do |t|
    t.jsonb "career_attributes", default: {}
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_careers_on_name", unique: true
  end

  create_table "questions", force: :cascade do |t|
    t.text "body", null: false
    t.datetime "created_at", null: false
    t.jsonb "options", default: {}
    t.integer "position", default: 0
    t.string "question_type", null: false
    t.datetime "updated_at", null: false
  end

  create_table "suggested_careers", force: :cascade do |t|
    t.bigint "career_id", null: false
    t.datetime "created_at", null: false
    t.boolean "favorite"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["career_id"], name: "index_suggested_careers_on_career_id"
    t.index ["user_id", "career_id"], name: "index_suggested_careers_on_user_id_and_career_id", unique: true
    t.index ["user_id"], name: "index_suggested_careers_on_user_id"
  end

  create_table "user_answers", force: :cascade do |t|
    t.jsonb "answer", default: {}
    t.datetime "created_at", null: false
    t.bigint "question_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["question_id"], name: "index_user_answers_on_question_id"
    t.index ["user_id", "question_id"], name: "index_user_answers_on_user_id_and_question_id", unique: true
    t.index ["user_id"], name: "index_user_answers_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.boolean "admin", default: false, null: false
    t.boolean "color_blind_mode", default: false, null: false
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.boolean "guest", default: false, null: false
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["guest"], name: "index_users_on_guest"
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "career_resources", "careers"
  add_foreign_key "suggested_careers", "careers"
  add_foreign_key "suggested_careers", "users"
  add_foreign_key "user_answers", "questions"
  add_foreign_key "user_answers", "users"
end
