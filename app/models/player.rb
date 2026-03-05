class Player < ApplicationRecord
  belongs_to :team
  belongs_to :contact
end