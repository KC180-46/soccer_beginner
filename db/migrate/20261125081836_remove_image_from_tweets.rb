class RemoveImageFromTweets < ActiveRecord::Migration[8.1]
  def change
    remove_column :tweets, :image, :string
  end
end
