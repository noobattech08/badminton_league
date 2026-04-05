class LeaderboardController < ApplicationController
  def index
    @players = Player.all.map do |player|
      wins = player.won_matches.count
      losses = player.lost_matches.count
      total = player.total_matches

      {
        player: player,
        wins: wins,
        losses: losses,
        total: total
      }
    end

    sort_by_highest_wins
    rank_players
  end

  private

  def sort_by_highest_wins
    @players = @players.sort_by { |p| -p[:wins] }
  end

  def rank_players
    @players.each_with_index do |p, index|
      p[:rank] = index + 1
    end
  end
end
