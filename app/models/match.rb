class Match < ApplicationRecord
  # Associations
  has_and_belongs_to_many :players
  belongs_to :winner, class_name: "Player", optional: true
end
