class Team < ApplicationRecord
  validates :name, presence: true

  has_many :players
  has_many :contacts, through: :players
  
  has_many :pairings

  belongs_to :division
end