require 'rails_helper'

RSpec.describe "Api::V1::Appointments", type: :request do
  describe "POST /api/v1/appointments" do
    let(:doctor) { create(:doctor) }
    let(:patient) { create(:patient) }
    let(:valid_attributes) {
      {
        appointment: {
          doctor_id: doctor.id,
          patient_id: patient.id,
          start_time: "2025-12-10T10:00:00Z",
          notes: "Checkup"
        }
      }
    }

    context "with valid parameters" do
      let(:user) { create(:user, role: :patient) }
      let(:headers) { Devise::JWT::TestHelpers.auth_headers({ 'Accept' => 'application/json', 'Content-Type' => 'application/json' }, user) }

      before do
        # Ensure doctor is available at the requested time
        create(:availability, doctor: doctor, day_of_week: Date.parse("2025-12-10").wday)
      end

      it "creates a new Appointment" do
        expect {
          post api_v1_appointments_path, params: valid_attributes.to_json, headers: headers
        }.to change(Appointment, :count).by(1)
      end

      it "renders a JSON response with the new appointment" do
        post api_v1_appointments_path, params: valid_attributes.to_json, headers: headers
        expect(response).to have_http_status(:created)
        expect(response.content_type).to match(a_string_including("application/json"))
      end
    end
  end
end
