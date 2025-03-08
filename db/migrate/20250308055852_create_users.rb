class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :email_address, null: false
      t.string :password_digest, null: false
      t.string :name, null: false
      t.string :instgram_link
      t.string :twitter_link
      t.string :phone_number

      t.timestamps
    end
    add_index :users, :email_address, unique: true
  end
end
