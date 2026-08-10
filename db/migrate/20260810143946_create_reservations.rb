class CreateReservations < ActiveRecord::Migration[7.1]
  def change
    create_table :reservations do |t|
      t.datetime :checkin
      t.datetime :checkout

      t.references :guest, foreign_key: { to_table: :users }
      t.references :listing, null: false, foreign_key: true


      t.timestamps
    end
  end
end
