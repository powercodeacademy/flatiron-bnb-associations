class CreateListings < ActiveRecord::Migration[7.1]
  def change
    create_table :listings do |t|
      t.string :address
      t.string :listing_type
      t.string :title
      t.text :description
      t.float :price
      t.references :neighborhood
      t.references :host, foreign_key: { to_table: :users }
      t.timestamps
    end
  end
end
