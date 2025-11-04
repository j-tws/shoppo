class CreateCartItems < ActiveRecord::Migration[8.0]
  def change
    create_table :cart_items do |t|
      t.timestamps

      t.string :name
      t.string :image_path
      t.string :retailer
      t.float :original_price
      t.float :sale_price
      t.float :savings_amount
      t.string :multibuy_data

      t.references :account, foreign_key: true
    end
  end
end
