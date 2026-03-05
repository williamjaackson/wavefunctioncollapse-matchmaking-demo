class RenamePlayersToContacts < ActiveRecord::Migration[8.1]
  def change
    rename_table :players, :contacts
  end
end
