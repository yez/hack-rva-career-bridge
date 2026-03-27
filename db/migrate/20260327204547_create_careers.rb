class CreateCareers < ActiveRecord::Migration[8.1]
  def change
    create_table :careers do |t|
      t.string :name, null: false
      t.text :description
      t.jsonb :career_attributes, default: {}

      t.index :name, unique: true

      t.timestamps
    end
  end
end
