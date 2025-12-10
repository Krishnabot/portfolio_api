class Article < ApplicationRecord
  has_one_attached :featured_image

  validates :title, presence: true
  validates :slug, presence: true, uniqueness: true
  validates :content, presence: true
  validates :published_at, presence: true
end
