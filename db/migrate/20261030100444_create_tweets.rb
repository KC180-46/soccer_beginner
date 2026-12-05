class CreateTweets < ActiveRecord::Migration[8.1]
  def change
    create_table :tweets do |t|
      t.string :name
      t.text :about
      t.string :post_type
      t.string :image
      t.string :belong_to
      t.integer :year
      t.string :competition

      t.timestamps
    end
  end
end
