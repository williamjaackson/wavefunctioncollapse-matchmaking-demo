class AddTimeslotToPairings < ActiveRecord::Migration[8.1]
  def change
    add_reference :pairings, :timeslot, null: false, foreign_key: true
  end
end
