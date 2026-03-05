class Pairing < ApplicationRecord
  belongs_to :fixture
  
  belongs_to :team_a, class_name: "Team"
  belongs_to :team_b, class_name: "Team"

  belongs_to :court
  belongs_to :timeslot
end