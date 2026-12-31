require "active_record_cr"

# This file is the schema source for the spec models (Article, Comment) —
# active_record_cr ≥ 0.2 generates model attributes at COMPILE time from
# db/schema.cr (the Rails schema.rb-syntax DSL; the codegen parses the
# dumper's rigid one-column-per-line format). Keep it in sync with the
# CREATE TABLE statements in .github/workflows/ci.yml and db/schema.yml.

ActiveRecord::Schema[8.1].define(version: 0) do

  create_table "articles", force: :cascade do |t|
    t.string "title"
    t.boolean "published", default: false, null: false
    t.bigint "priority", default: 0, null: false
    t.bigint "user_id"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "comments", force: :cascade do |t|
    t.bigint "article_id"
    t.string "body"
  end
end
