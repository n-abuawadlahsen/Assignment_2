class CreateChallengeParticipants < ActiveRecord::Migration[8.0]
  def change
    create_table :challenge_participants do |t|
      t.references :challenge, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.datetime :join_date, null: false
      t.integer :points, default: 0

      t.timestamps
    end

    add_index :challenge_participants, [:user_id, :challenge_id], unique: true
  end
end
