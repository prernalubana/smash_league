class MatchesController < ApplicationController
  before_action :set_match, only: %i(show update edit)

  def index
    @matches = Match.includes(:players).order(scheduled_at: :desc)
  end

  def show
  end

  def new
    @match = Match.new
  end

  def edit
  end

  def create
    @match = Match.new(match_params)

    if @match.save
      redirect_to matches_path, notice: "Match scheduled successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    @match.update!(match_params)
    redirect_to match_path(@match), notice: "Match result updated."
  end

  private

  def set_match
    @match = Match.find(params[:id])
  end

  def match_params
    params.require(:match).permit(:scheduled_at, :winner_id, player_ids: [])
  end
end
