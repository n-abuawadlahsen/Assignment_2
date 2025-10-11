class ProgressEntriesController < ApplicationController
  before_action :require_login
  before_action :set_challenge, only: [:new, :create]
  before_action :set_progress_entry, only: [:edit, :update, :destroy]
  before_action :authorize_user, only: [:edit, :update, :destroy]

  def new
    @progress_entry = @challenge.progress_entries.build(user: current_user)

    unless @challenge.users.include?(current_user)
      flash[:alert] = "You must join the challenge before logging progress."
      redirect_to @challenge
    end
  end

  def create
    @progress_entry = @challenge.progress_entries.build(progress_entry_params)
    @progress_entry.user = current_user

    if @progress_entry.save
      flash[:notice] = "Progress logged successfully! You earned #{@progress_entry.points} points."
      redirect_to @challenge
    else
      flash.now[:alert] = "There was an error logging your progress."
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @progress_entry.update(progress_entry_params)
      flash[:notice] = "Progress entry updated successfully!"
      redirect_to @progress_entry.challenge
    else
      flash.now[:alert] = "There was an error updating your progress entry."
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    challenge = @progress_entry.challenge
    @progress_entry.destroy
    flash[:notice] = "Progress entry deleted successfully."
    redirect_to challenge
  end

  private

  def set_challenge
    @challenge = Challenge.find(params[:challenge_id])
  end

  def set_progress_entry
    @progress_entry = ProgressEntry.find(params[:id])
  end

  def authorize_user
    unless @progress_entry.user == current_user
      flash[:alert] = "You can only edit your own progress entries."
      redirect_to @progress_entry.challenge
    end
  end

  def progress_entry_params
    params.require(:progress_entry).permit(:entry_date, :points)
  end
end
