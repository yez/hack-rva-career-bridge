# frozen_string_literal: true

class AddColorBlindModeToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :color_blind_mode, :boolean, null: false, default: false
  end
end
