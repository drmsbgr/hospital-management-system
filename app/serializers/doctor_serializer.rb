class DoctorSerializer
  include JSONAPI::Serializer
  attributes :name, :specialty
end
