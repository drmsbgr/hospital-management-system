class CreateAvailabilities < ActiveRecord::Migration[8.0]
  def change
    create_table :availabilities do |t|
      t.references :doctor, null: false, foreign_key: true
      t.integer :day_of_week
      t.time :start_hour
      t.time :end_hour

      t.timestamps
    end
  end
end
