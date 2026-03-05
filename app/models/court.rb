class Court < ApplicationRecord
  validates :name, presence: true

  has_many :pairings
end