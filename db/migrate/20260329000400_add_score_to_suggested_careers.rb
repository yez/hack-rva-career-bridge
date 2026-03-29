class AddScoreToSuggestedCareers < ActiveRecord::Migration[8.1]
  def change
    add_column :suggested_careers, :score, :float
  end
end
