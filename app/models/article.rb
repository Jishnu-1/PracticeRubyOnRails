class Article < ApplicationRecord
  has_and_belongs_to_many :users
  has_many :tags, as: :taggable
  validates :title, presence: true
  validates :title, uniqueness: true
  validates :body, presence: true
end
