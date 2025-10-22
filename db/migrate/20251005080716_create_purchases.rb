class CreatePurchases < ActiveRecord::Migration[8.0]
  def change
    create_table :purchases do |t|
      t.integer :amount_cents
      t.string :description

      t.timestamps
    end
  end
end
