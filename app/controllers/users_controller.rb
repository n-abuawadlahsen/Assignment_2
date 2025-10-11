class UsersController < ApplicationController
  before_action :require_login, only: [:show, :edit, :update, :badges]
  before_action :set_user, only: [:show, :edit, :update, :badges]
  before_action :authorize_user, only: [:edit, :update]

  def new
    @user = User.new
    redirect_to dashboard_path if logged_in?
  end

  def create
    @user = User.new(user_params)

    if @user.save
      session[:user_id] = @user.id
      flash[:notice] = "Welcome to Fitness Challenge App, #{@user.name}!"
      redirect_to dashboard_path
    else
      flash.now[:alert] = "There was an error creating your account."
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @challenges = @user.challenges.includes(:creator)
    @created_challenges = @user.created_challenges
    @total_points = @user.challenge_participants.sum(:points)
    @earned_badges = @user.user_badges.includes(:badge).order(awarded_at: :desc)
  end

  def edit
  end

  def update
    if @user.update(user_update_params)
      flash[:notice] = "Profile updated successfully!"
      redirect_to user_path(@user)
    else
      flash.now[:alert] = "There was an error updating your profile."
      render :edit, status: :unprocessable_entity
    end
  end

  def badges
    @user_badges = @user.user_badges.includes(:badge).order(awarded_at: :desc)
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def authorize_user
    unless current_user == @user
      flash[:alert] = "You can only edit your own profile."
      redirect_to root_path
    end
  end

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation)
  end

  def user_update_params
    if params[:user][:password].blank?
      params.require(:user).permit(:name, :email)
    else
      params.require(:user).permit(:name, :email, :password, :password_confirmation)
    end
  end
end
