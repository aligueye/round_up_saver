class AddUserToTransfer < ActiveRecord::Migration[8.0]
  def change
    add_reference :transfers, :user, null: true, foreign_key: true
  end
end
