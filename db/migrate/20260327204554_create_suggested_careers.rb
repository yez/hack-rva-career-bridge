class CreateSuggestedCareers < ActiveRecord::Migration[8.1]
  def change
    create_table :suggested_careers do |t|
      t.references :user, null: false, foreign_key: true
      t.references :career, null: false, foreign_key: true
      t.boolean :favorite, default: nil

      t.timestamps

      t.index [:user_id, :career_id], unique: true
    end
  end
end
