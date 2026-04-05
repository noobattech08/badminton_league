class PlayersController < ApplicationController
  before_action :set_player, only: %i[ show edit update destroy ]

  def index
    @players = Player.all
  end

  def show
  end

  def new
    @player = Player.new
  end

  def edit
  end

  def create
    @player = Player.new(player_params)

    respond_to do |format|
      if @player.save
        format.html { redirect_to @player, notice: "Player was successfully created." }
        format.json { render :show, status: :created, location: @player }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @player.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @player.update(player_params)
        format.html { redirect_to @player, notice: "Player was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @player }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @player.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @player = Player.find(params[:id])

    if @player.destroy
      respond_to do |format|
        format.html { redirect_to players_path, notice: "Player was successfully destroyed.", status: :see_other }
        format.json { head :no_content }
      end
    else
      flash[:alert] = "Player cannot be deleted because they are part of a match."
      respond_to do |format|
        format.html { redirect_to players_path, status: :see_other }
        format.json { render json: @player.errors, status: :unprocessable_entity }
      end
    end
  end

  private
    def set_player
      @player = Player.find(params.expect(:id))
    end

    def player_params
      params.expect(player: [ :name ])
    end
end
