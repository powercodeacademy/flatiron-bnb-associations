class CreateListings < ActiveRecord::Migration[7.1]
  def change
    create_table :listings do |t|
      t.string :title
      t.string :description
      t.string :address
      t.string :listing_type
      t.float :price
      
      t.references :neighborhood, null: false, foreign_key: true
      t.references :host, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
