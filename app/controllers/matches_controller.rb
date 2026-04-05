class MatchesController < ApplicationController
  def index
    @matches = Match.all
  end

  def show
  end

  def new
    @match = Match.new
    @players = Player.all
  end

  def create
    winner_id = params[:match][:winner_id].presence&.to_i
    loser_id  = params[:match][:loser_id].presence&.to_i

    @players = Player.all

    # Check if they are the same
    if winner_id == loser_id
      flash.now[:alert] = "Winner and Loser cannot be the same player"
      @match = Match.new
      render :new and return
    end

    @match = Match.new(winner_id: winner_id, loser_id: loser_id)

    if @match.save
      redirect_to matches_path, notice: "Match created successfully!"
    else
      render :new
    end
  end
end