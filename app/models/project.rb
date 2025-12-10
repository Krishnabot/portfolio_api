class Project < ApplicationRecord
  has_one_attached :logo

  validates :name, presence: true
  validates :description, presence: true
end
