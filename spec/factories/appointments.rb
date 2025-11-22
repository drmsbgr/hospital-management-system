FactoryBot.define do
  factory :appointment do
    association :doctor
    association :patient
    start_time { Time.now + 1.day }
    end_time { start_time + 1.hour }
    status { :pending }
  end
end
