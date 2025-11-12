class ChangeTypeOfPublisher < ActiveRecord::Migration[5.2]
  def up
    change_column :articles, :publisher, :text
    #Ex:- change_column("admin_users", "email", :string, :limit =>25)
  end
  def down 
    change_column :articles, :publisher, :string
    #Ex:- change_column("admin_users", "email", :string, :limit =>25)
  end
end
