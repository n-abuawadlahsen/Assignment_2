class User < ApplicationRecord
  has_secure_password

  # Associations
  has_many :created_challenges, class_name: "Challenge", foreign_key: "creator_id", dependent: :destroy
  has_many :challenge_participants, dependent: :destroy
  has_many :challenges, through: :challenge_participants
  has_many :progress_entries, dependent: :destroy
  has_many :user_badges, dependent: :destroy
  has_many :badges, through: :user_badges

  # Validations
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, presence: true, length: { minimum: 6 }, if: :password_required?

  private

  def password_required?
    password_digest.nil? || password.present?
  end
end
