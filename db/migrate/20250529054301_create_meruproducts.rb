class CreateMeruproducts < ActiveRecord::Migration[8.0]
  def change
    create_table :meruproducts do |t|
      t.string :name
      t.integer :price
      t.text :description
      t.string :image_url
      t.string :seller_name
      t.float :seller_rating
      t.string :status
      t.string :shipping_fee
      t.string :shipping_method
      t.string :estimated_delivery
      t.string :category

      t.timestamps
    end
  end
end
