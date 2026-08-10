class AddGuestToReservation < ActiveRecord::Migration[7.1]
  def change
    add_reference :reservations, :guest, foreign_key: { to_table: :users }
  end
end
