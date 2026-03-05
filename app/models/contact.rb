class Contact < ApplicationRecord
  validates :name, presence: true

  has_many :players
  has_many :teams, through: :players
end