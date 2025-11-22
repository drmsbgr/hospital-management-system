class AppointmentSerializer
  include JSONAPI::Serializer
  attributes :start_time, :end_time, :status, :notes
end
