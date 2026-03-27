class CreateUserAnswers < ActiveRecord::Migration[8.1]
  def change
    create_table :user_answers do |t|
      t.references :user, null: false, foreign_key: true
      t.references :question, null: false, foreign_key: true
      t.jsonb :answer, default: {}

      t.timestamps

      t.index [:user_id, :question_id], unique: true
    end
  end
end
