FactoryBot.define do
  factory :availability do
    association :doctor
    day_of_week { 1 } # Monday
    start_hour { "09:00" }
    end_hour { "17:00" }
  end
end
