class User < ApplicationRecord
    has_and_belongs_to_many :articles, join_table: "table_name", foreign_key: "students_id"
    has_many :project_users
    has_many :projects, through: :project_users
end