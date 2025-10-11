class Challenge < ApplicationRecord
  # Associations
  belongs_to :creator, class_name: "User"
  has_many :challenge_participants, dependent: :destroy
  has_many :users, through: :challenge_participants
  has_many :progress_entries, dependent: :destroy

  # Validations
  validates :title, presence: true
  validates :description, presence: true
  validates :category, presence: true
  validates :start_date, presence: true
  validates :end_date, presence: true
  validate :end_date_after_start_date

  # Scopes
  scope :active, -> { where("start_date <= ? AND end_date >= ?", Time.current, Time.current) }
  scope :upcoming, -> { where("start_date > ?", Time.current) }
  scope :completed, -> { where("end_date < ?", Time.current) }
  scope :by_category, ->(category) { where(category: category) if category.present? }

  private

  def end_date_after_start_date
    return if end_date.blank? || start_date.blank?

    if end_date < start_date
      errors.add(:end_date, "must be after the start date")
    end
  end
end
