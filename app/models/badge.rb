class Badge < ApplicationRecord
  # Associations
  has_many :user_badges, dependent: :destroy
  has_many :users, through: :user_badges

  # Validations
  validates :name, presence: true, uniqueness: true
  validates :description, presence: true
end
