class Team < ApplicationRecord
  validates :name, presence: true

  has_many :players
  has_many :contacts, through: :players
end