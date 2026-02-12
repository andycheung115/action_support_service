class AddTextToUsers < ActiveRecord::Migration[7.2]
  def change
    add_column :users, :text, :string
  end
end
