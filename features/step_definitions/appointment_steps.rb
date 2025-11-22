Given('a registered doctor {string} is available on {string} at {string}') do |name, date, time|
  user = create(:user)
  @doctor = create(:doctor, name: name, user: user)
  # Create availability for this day/time
  d = Date.parse(date)
  day_of_week = d.wday
  create(:availability, doctor: @doctor, day_of_week: day_of_week, start_hour: "09:00", end_hour: "17:00")
end

Given('I am logged in as a patient {string}') do |name|
  user = create(:user, role: :patient)
  @patient = create(:patient, name: name, user: user)
  
  # Generate auth headers
  headers = Devise::JWT::TestHelpers.auth_headers({}, user)
  headers.each do |k, v|
    header k, v
  end
  header 'Accept', 'application/json'
  header 'Content-Type', 'application/json'
end

When('I send a POST request to {string} with:') do |path, table|
  data = table.hashes.first
  
  params = {
    appointment: {
      doctor_id: @doctor.id,
      patient_id: @patient.id,
      start_time: data['start_time']
    }
  }
  post path, params.to_json
end

Then('the response status code should be {int}') do |status_code|
  expect(last_response.status).to eq(status_code)
end

Then('the response should contain the appointment details') do
  json = JSON.parse(last_response.body)
  expect(json['data']['attributes']['start_time']).to be_present
end
