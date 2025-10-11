class DashboardController < ApplicationController
  before_action :require_login

  def index
    @user = current_user

    # Get challenges user is participating in
    @active_challenges = @user.challenges.active.includes(:creator, :challenge_participants)
    @upcoming_challenges = @user.challenges.upcoming.includes(:creator)
    @completed_challenges = @user.challenges.completed.includes(:creator).limit(5)

    # Get challenges created by user
    @created_challenges = @user.created_challenges.order(start_date: :desc).limit(5)

    # Get user's recent progress entries
    @recent_progress = @user.progress_entries
                            .includes(:challenge)
                            .order(entry_date: :desc)
                            .limit(10)

    # Get user statistics
    @total_points = @user.challenge_participants.sum(:points)
    @challenges_joined_count = @user.challenges.count
    @challenges_created_count = @user.created_challenges.count
    @badges_earned_count = @user.badges.count

    # Get recent badges
    @recent_badges = @user.user_badges.includes(:badge).order(awarded_at: :desc).limit(5)

    # Get user's current rankings in active challenges
    @rankings = []
    @active_challenges.each do |challenge|
      participant = challenge.challenge_participants.find_by(user: @user)
      if participant
        rank = challenge.challenge_participants.where("points > ?", participant.points).count + 1
        total_participants = challenge.challenge_participants.count
        @rankings << { challenge: challenge, rank: rank, total: total_participants, points: participant.points }
      end
    end
  end
end
