class CreateChallenges < ActiveRecord::Migration[8.0]
  def change
    create_table :challenges do |t|
      t.string :title, null: false
      t.text :description, null: false
      t.string :category, null: false
      t.datetime :start_date, null: false
      t.datetime :end_date, null: false
      t.text :point_rule
      t.references :creator, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end

    add_index :challenges, :category
    add_index :challenges, :start_date
    add_index :challenges, :end_date
  end
end
