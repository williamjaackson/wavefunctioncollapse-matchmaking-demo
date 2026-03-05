class CreatePlayersTable < ActiveRecord::Migration[8.1]
  def change
    create_table :players do |t|
      t.references :contact, null: false, foreign_key: true
      t.references :team, null: false, foreign_key: true

      t.timestamps
    end
  end
end
