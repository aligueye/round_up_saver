class AddTransferToRoundUps < ActiveRecord::Migration[8.0]
  def change
    add_reference :round_ups, :transfer, null: true, foreign_key: true
  end
end
