class Timeslot < ApplicationRecord
  validates :timeslot, presence: true

  has_many :pairings

  def time
    timeslot.in_time_zone("Brisbane").strftime("%H:%M")
  end
end
