class ChallengeParticipant < ApplicationRecord
  # Associations
  belongs_to :challenge
  belongs_to :user

  # Validations
  validates :user_id, uniqueness: { scope: :challenge_id, message: "has already joined this challenge" }
  validates :points, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :join_date, presence: true

  # Callbacks
  before_validation :set_default_join_date, on: :create
  before_validation :set_default_points, on: :create

  # Instance methods
  def update_points!
    total = ProgressEntry.where(challenge_id: challenge_id, user_id: user_id).sum(:points)
    update(points: total)
  end

  private

  def set_default_join_date
    self.join_date ||= Time.current
  end

  def set_default_points
    self.points ||= 0
  end
end
