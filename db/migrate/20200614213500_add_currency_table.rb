# frozen_string_literal: true

class AddCurrencyTable < ActiveRecord::Migration[6.0]
  def change
    create_table :currencies do |t|
      t.string :code
      t.date :date, unique: true
      t.integer :rate_cents
      t.string :base_code
      t.timestamps
    end
  end
end
