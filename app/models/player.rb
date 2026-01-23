class Player < ApplicationRecord
  # Associations
  has_and_belongs_to_many :matches
  has_many :won_matches, class_name: "Match", foreign_key: "winner_id"

  # Validations
  validates :name, presence: true
  validates :player_id, uniqueness: true

  # scope
  scope :sort_by_wins, -> { left_joins(:won_matches).group("players.id").order("COUNT(matches.id) DESC") }

  # real time stats
  def wins
    won_matches.count
  end

  def losses
    matches.where.not(winner_id: id).count
  end
end
