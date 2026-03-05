class AddDivisionsToTeams < ActiveRecord::Migration[8.1]
  def change
    add_reference :teams, :division, foreign_key: true
  end
end