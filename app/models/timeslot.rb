class Timeslot < ApplicationRecord
  validates :timeslot, presence: true

  has_many :pairings
end