class Fixture < ApplicationRecord
  validates :date, presence: true

  has_many :pairings, dependent: :destroy
end