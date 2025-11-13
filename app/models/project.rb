class Project < ApplicationRecord
    has_many :tags, as: :taggable
    has_many :project_users
    has_many :users, through: :project_users
    validates :name, length: {minimum:2, maximum:50}
    validates :name, format: { with: /\A[a-ZA-Z] + \z/, message: "only letters are allowed "}

    validate :validate_name

    def validate_name
        return if name.blank?

        if name.strip.downcase.starts_with?("a")
            errors.add(:name, "cannot start with letter a")
        end
    end
end