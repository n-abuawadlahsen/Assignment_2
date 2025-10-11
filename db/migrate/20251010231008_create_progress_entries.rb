class CreateProgressEntries < ActiveRecord::Migration[8.0]
  def change
    create_table :progress_entries do |t|
      t.references :challenge, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.datetime :entry_date, null: false
      t.integer :points, null: false, default: 0

      t.timestamps
    end

    add_index :progress_entries, [:challenge_id, :user_id]
    add_index :progress_entries, :entry_date
  end
end
