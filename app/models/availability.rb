class Availability < ApplicationRecord
  belongs_to :doctor
  
  validates :day_of_week, :start_hour, :end_hour, presence: true
  validates :day_of_week, inclusion: { in: 0..6 }
end
