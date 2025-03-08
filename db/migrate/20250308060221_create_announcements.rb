class CreateAnnouncements < ActiveRecord::Migration[8.0]
  def change
    create_table :announcements do |t|
      t.string :title
      t.text :description
      t.references :tags, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.string :location
      t.integer :periodicity

      t.timestamps
    end
  end
end
