class Project < ApplicationRecord
    has_many :tags, as: :taggable
    has_many :project_users
    has_many :users, through: :project_users
end
