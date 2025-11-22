# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

require 'faker'

# Clean database
Appointment.destroy_all
Availability.destroy_all
Doctor.destroy_all
Patient.destroy_all
User.destroy_all

puts "Database cleaned"

# Create Doctors
specialties = ["Cardiology", "Dermatology", "Neurology", "Pediatrics", "Psychiatry"]

5.times do |i|
  user = User.create!(
    email: "doctor#{i+1}@example.com",
    password: "password",
    jti: SecureRandom.uuid
  )
  
  doctor = Doctor.create!(
    user: user,
    name: Faker::Name.name,
    specialty: specialties.sample
  )

  # Add availability (Mon-Fri, 9-5)
  (1..5).each do |day|
    Availability.create!(
      doctor: doctor,
      day_of_week: day,
      start_hour: "09:00",
      end_hour: "17:00"
    )
  end
end

puts "Created 5 doctors with availability"

# Create Patients
5.times do |i|
  user = User.create!(
    email: "patient#{i+1}@example.com",
    password: "password",
    jti: SecureRandom.uuid
  )

  Patient.create!(
    user: user,
    name: Faker::Name.name,
    email: user.email
  )
end

puts "Created 5 patients"

# Create Appointments
doctor = Doctor.first
patient = Patient.first

# Future appointment
# Ensure we pick a Monday (day 1) at 12:00 UTC (safe middle of day)
next_monday = Date.today.next_week(:monday)
start_time = Time.utc(next_monday.year, next_monday.month, next_monday.day, 12, 0, 0)
end_time = start_time + 1.hour

Appointment.create!(
  doctor: doctor,
  patient: patient,
  start_time: start_time,
  end_time: end_time,
  status: :confirmed,
  notes: "Initial checkup"
)

puts "Created sample appointment"
