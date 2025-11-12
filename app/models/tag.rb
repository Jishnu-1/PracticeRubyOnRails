# app/models/tag.rb
class Tag < ApplicationRecord
  belongs_to :taggable, polymorphic: true
end