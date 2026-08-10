class CreateReservations < ActiveRecord::Migration[7.1]
  def change
    create_table :reservations do |t|
      t.date :checkin
      t.date :checkout
      t.references :listing, null: false, foreign_key: true
      t.integer :guest_id

      t.timestamps
    end
  end
end
