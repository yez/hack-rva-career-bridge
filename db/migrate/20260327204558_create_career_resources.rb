class CreateCareerResources < ActiveRecord::Migration[8.1]
  def change
    create_table :career_resources do |t|
      t.references :career, null: false, foreign_key: true
      t.string :name
      t.string :resource_type
      t.jsonb :details, default: {}

      t.timestamps
    end
  end
end
