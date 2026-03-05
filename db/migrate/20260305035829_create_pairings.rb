class CreatePairings < ActiveRecord::Migration[8.1]
  def change
    create_table :pairings do |t|
      t.string :court

      t.references :fixture, null: false, foreign_key: true
      t.references :team_a, null: false, foreign_key: { to_table: :teams }
      t.references :team_b, null: false, foreign_key: { to_table: :teams }

      t.timestamps
    end
  end
end
