class CreateTransfers < ActiveRecord::Migration[8.0]
  def change
    create_table :transfers do |t|
      t.integer :total_cents
      t.datetime :triggered_at

      t.timestamps
    end
  end
end
