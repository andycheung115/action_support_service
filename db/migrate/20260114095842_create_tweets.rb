class CreateTweets < ActiveRecord::Migration[7.2]
  def change
    create_table :tweets do |t|
      t.string :first_step
      t.string :reason

      t.timestamps
    end
  end
end
