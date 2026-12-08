class AddNameToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :first_name, :string
    add_column :users, :last_name, :string
    add_column :users, :name, :virtual, type: :string, as: "first_name || ' ' || last_name"
  end
end
