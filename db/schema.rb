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

ActiveRecord::Schema[8.1].define(version: 2026_03_05_063850) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "contacts", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "courts", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
  end

  create_table "divisions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "fixtures", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "date"
    t.datetime "updated_at", null: false
  end

  create_table "pairings", force: :cascade do |t|
    t.bigint "court_id", null: false
    t.datetime "created_at", null: false
    t.bigint "fixture_id", null: false
    t.bigint "team_a_id", null: false
    t.bigint "team_b_id", null: false
    t.bigint "timeslot_id", null: false
    t.datetime "updated_at", null: false
    t.index ["court_id"], name: "index_pairings_on_court_id"
    t.index ["fixture_id"], name: "index_pairings_on_fixture_id"
    t.index ["team_a_id"], name: "index_pairings_on_team_a_id"
    t.index ["team_b_id"], name: "index_pairings_on_team_b_id"
    t.index ["timeslot_id"], name: "index_pairings_on_timeslot_id"
  end

  create_table "players", force: :cascade do |t|
    t.bigint "contact_id", null: false
    t.datetime "created_at", null: false
    t.bigint "team_id", null: false
    t.datetime "updated_at", null: false
    t.index ["contact_id"], name: "index_players_on_contact_id"
    t.index ["team_id"], name: "index_players_on_team_id"
  end

  create_table "teams", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "division_id"
    t.string "name"
    t.datetime "updated_at", null: false
    t.index ["division_id"], name: "index_teams_on_division_id"
  end

  create_table "timeslots", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "timeslot", precision: nil, null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "pairings", "courts"
  add_foreign_key "pairings", "fixtures"
  add_foreign_key "pairings", "teams", column: "team_a_id"
  add_foreign_key "pairings", "teams", column: "team_b_id"
  add_foreign_key "pairings", "timeslots"
  add_foreign_key "players", "contacts"
  add_foreign_key "players", "teams"
  add_foreign_key "teams", "divisions"
end
