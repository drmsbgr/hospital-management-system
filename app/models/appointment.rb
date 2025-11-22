class Appointment < ApplicationRecord
  belongs_to :doctor
  belongs_to :patient

  enum :status, { pending: 0, confirmed: 1, cancelled: 2 }, default: :pending

  validates :start_time, presence: true
  validate :doctor_availability_check, on: :create

  private

  def doctor_availability_check
    return unless start_time && doctor

    # Set default end_time if not present (e.g., 1 hour duration)
    self.end_time ||= start_time + 1.hour

    # Check if doctor has availability for this day and time
    day_of_week = start_time.wday
    availability = doctor.availabilities.find_by(day_of_week: day_of_week)

    unless availability
      errors.add(:base, "Doctor is not working on this day")
      return
    end

    # Check time range
    appt_start_hour = start_time.strftime("%H:%M")
    appt_end_hour = end_time.strftime("%H:%M")
    
    avail_start = availability.start_hour.strftime("%H:%M")
    avail_end = availability.end_hour.strftime("%H:%M")

    if appt_start_hour < avail_start || appt_end_hour > avail_end
      errors.add(:base, "Appointment time is outside of doctor's working hours")
    end

    # Check for overlapping appointments
    if doctor.appointments.where.not(id: id).where("start_time < ? AND end_time > ?", end_time, start_time).exists?
      errors.add(:base, "Doctor is not available at this time (overlap)")
    end
  end
end
