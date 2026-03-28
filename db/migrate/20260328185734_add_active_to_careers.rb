class AddActiveToCareers < ActiveRecord::Migration[8.1]
  def change
    add_column :careers, :active, :boolean, default: true, null: false
  end
end
