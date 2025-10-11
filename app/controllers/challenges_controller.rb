class ChallengesController < ApplicationController
  before_action :require_login, except: [:index, :show]
  before_action :set_challenge, only: [:show, :edit, :update, :destroy, :join, :leave, :leaderboard]
  before_action :authorize_creator, only: [:edit, :update, :destroy]

  def index
    @challenges = Challenge.includes(:creator, :challenge_participants)

    # Filter by category
    if params[:category].present?
      @challenges = @challenges.by_category(params[:category])
    end

    # Filter by status
    case params[:status]
    when "active"
      @challenges = @challenges.active
    when "upcoming"
      @challenges = @challenges.upcoming
    when "completed"
      @challenges = @challenges.completed
    end

    # Search by title or description
    if params[:search].present?
      search_term = "%#{params[:search]}%"
      @challenges = @challenges.where("title ILIKE ? OR description ILIKE ?", search_term, search_term)
    end

    @challenges = @challenges.order(start_date: :desc)

    # Get all categories for filter dropdown
    @categories = Challenge.distinct.pluck(:category).sort
  end

  def show
    @participants = @challenge.challenge_participants.includes(:user).order(points: :desc)
    @is_participant = logged_in? && @challenge.users.include?(current_user)
    @participant = @challenge.challenge_participants.find_by(user: current_user) if @is_participant
  end

  def new
    @challenge = Challenge.new
  end

  def create
    @challenge = current_user.created_challenges.build(challenge_params)

    if @challenge.save
      flash[:notice] = "Challenge created successfully!"
      redirect_to @challenge
    else
      flash.now[:alert] = "There was an error creating the challenge."
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @challenge.update(challenge_params)
      flash[:notice] = "Challenge updated successfully!"
      redirect_to @challenge
    else
      flash.now[:alert] = "There was an error updating the challenge."
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @challenge.destroy
    flash[:notice] = "Challenge deleted successfully."
    redirect_to challenges_path
  end

  def join
    if @challenge.users.include?(current_user)
      flash[:alert] = "You have already joined this challenge."
    elsif @challenge.start_date > Time.current
      # Can join upcoming challenge
      ChallengeParticipant.create!(challenge: @challenge, user: current_user)
      flash[:notice] = "You have successfully joined the challenge!"
    elsif @challenge.end_date < Time.current
      flash[:alert] = "This challenge has already ended."
    else
      # Active challenge
      ChallengeParticipant.create!(challenge: @challenge, user: current_user)
      flash[:notice] = "You have successfully joined the challenge!"
    end

    redirect_to @challenge
  end

  def leave
    participant = @challenge.challenge_participants.find_by(user: current_user)

    if participant
      participant.destroy
      flash[:notice] = "You have left the challenge."
    else
      flash[:alert] = "You are not a participant of this challenge."
    end

    redirect_to @challenge
  end

  def leaderboard
    @participants = @challenge.challenge_participants
                             .includes(:user)
                             .order(points: :desc)
  end

  private

  def set_challenge
    @challenge = Challenge.find(params[:id])
  end

  def authorize_creator
    unless @challenge.creator == current_user || current_user.is_admin?
      flash[:alert] = "You can only edit challenges you created."
      redirect_to @challenge
    end
  end

  def challenge_params
    params.require(:challenge).permit(:title, :description, :category, :start_date, :end_date, :point_rule)
  end
end
