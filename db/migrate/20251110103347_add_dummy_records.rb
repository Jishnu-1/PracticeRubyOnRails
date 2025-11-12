class AddDummyRecords < ActiveRecord::Migration[5.2]
  def change
    reversible do |dir|
      dir.up do 
        10.times do |i|
          puts "Creating Article #{i+20}"
          Article.create(
            title: "Title #{i+20}",
            body: "Body #{i+20}"
          )
        end
      end

      dir.down do
        10.times do |i|
          puts "Deleting Article #{i+20}"
          Article.find_by(title: "Title #{i+20}").destroy
        end
      end
    end
          
  end
end
