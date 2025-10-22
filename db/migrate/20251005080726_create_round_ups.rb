class CreateRoundUps < ActiveRecord::Migration[8.0]
  def change
    create_table :round_ups do |t|
      t.integer :amount_cents
      t.references :purchase, null: false, foreign_key: true

      t.timestamps
    end
  end
end
