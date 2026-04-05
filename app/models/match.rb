class Match < ApplicationRecord
  belongs_to :winner, class_name: "Player"
  belongs_to :loser, class_name: "Player"

  validate :must_have_at_least_two_players

  private

  def must_have_at_least_two_players
    if Player.count < 2
      errors.add(:base, "At least 2 players are required to create a match")
    end
  end
end
