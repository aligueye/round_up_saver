class CreateUsers < ActiveRecord::Migration[8.0]
    def change
    create_table :users do |t|
      t.string :email, null: false
      t.string :name
      t.timestamps
    end
    add_index :users, :email, unique: true

    create_table :accounts do |t|
      t.references :user, null: false, foreign_key: true
      t.string :kind, null: false, default: "checking" # checking, brokerage, etc.
      t.timestamps
    end
  end
end
