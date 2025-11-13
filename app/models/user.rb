class User < ApplicationRecord
    has_and_belongs_to_many :articles, join_table: "table_name", foreign_key: "students_id"
    has_many :project_users
    has_many :projects, through: :project_users
    validate :validate_user_age

    def validate_user_age
        return if age.blank?
        if age < 18
            errors.add(:age, "age cannot be less than 18")
        end
    end
end