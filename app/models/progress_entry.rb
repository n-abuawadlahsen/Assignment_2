class ProgressEntry < ApplicationRecord
  # Associations
  belongs_to :challenge
  belongs_to :user

  # Validations
  validates :entry_date, presence: true
  validates :points, presence: true, numericality: { greater_than_or_equal_to: 0 }

  # Callbacks
  before_validation :set_default_entry_date, on: :create
  after_save :update_participant_points
  after_destroy :update_participant_points

  private

  def set_default_entry_date
    self.entry_date ||= Time.current
  end

  def update_participant_points
    participant = ChallengeParticipant.find_by(challenge_id: challenge_id, user_id: user_id)
    participant&.update_points!
  end
end
