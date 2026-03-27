class CreateQuestions < ActiveRecord::Migration[8.1]
  def change
    create_table :questions do |t|
      t.text :body, null: false
      t.string :question_type, null: false
      t.jsonb :options, default: {}
      t.integer :position, default: 0

      t.timestamps
    end
  end
end
