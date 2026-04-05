class Player < ApplicationRecord
  has_many :won_matches, class_name: 'Match', foreign_key: 'winner_id', dependent: :restrict_with_error
  has_many :lost_matches, class_name: 'Match', foreign_key: 'loser_id', dependent: :restrict_with_error

  def total_matches
    total = won_matches + lost_matches
    total.count
  end
end
