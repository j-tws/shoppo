class AddUsersTable < ActiveRecord::Migration[8.0]
  def change
    create_table :accounts do |t|
      t.string :name
      t.string :email
      t.string :uid
      t.string :provider

      t.timestamps
    end
  end
end
