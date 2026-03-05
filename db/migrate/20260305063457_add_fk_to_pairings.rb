class AddFkToPairings < ActiveRecord::Migration[8.1]
  def change
    remove_column :pairings, :court
    Pairing.delete_all
    add_reference :pairings, :court, null: false, foreign_key: true
  end
end
