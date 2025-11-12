class CreateArticlesUsersJoinTable < ActiveRecord::Migration[5.2]
  def change
    create_join_table :articles, :users
  end
end
