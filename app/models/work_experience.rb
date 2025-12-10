class WorkExperience < ApplicationRecord
  has_one_attached :logo

  validates :company, presence: true
  validates :role, presence: true
  validates :start_date, presence: true
end
