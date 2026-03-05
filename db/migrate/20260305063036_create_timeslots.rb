class CreateTimeslots < ActiveRecord::Migration[8.1]
  def change
    create_table :timeslots do |t|
      t.timestamp :timeslot, null: false

      t.timestamps
    end
  end
end
