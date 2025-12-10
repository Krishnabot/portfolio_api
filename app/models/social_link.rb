class SocialLink < ApplicationRecord
  validates :platform, presence: true
  validates :url, presence: true
  validates :label, presence: true
end
