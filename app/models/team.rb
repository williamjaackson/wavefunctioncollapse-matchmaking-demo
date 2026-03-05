class Team < ApplicationRecord
  validates :name, presence: true

  has_many :players
  has_many :contacts, through: :players

  belongs_to :division
end