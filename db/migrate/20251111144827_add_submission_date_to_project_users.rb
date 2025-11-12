class AddSubmissionDateToProjectUsers < ActiveRecord::Migration[5.2]
  def change
    add_column :project_users, :submission_date, :string
    add_column :project_users, :date, :string
  end
end
