class CreateBookings < ActiveRecord::Migration[7.0]
  def change
    create_table :bookings do |t|
      t.string :name
      t.string :email
      t.datetime :event_date
      t.string :event_type
      t.text :notes

      t.timestamps
    end
  end
end
