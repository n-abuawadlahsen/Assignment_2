class UserBadge < ApplicationRecord
  # Associations
  belongs_to :user
  belongs_to :badge

  # Validations
  validates :user_id, uniqueness: { scope: :badge_id, message: "has already earned this badge" }
  validates :awarded_at, presence: true

  # Callbacks
  before_validation :set_default_awarded_at, on: :create

  private

  def set_default_awarded_at
    self.awarded_at ||= Time.current
  end
end
