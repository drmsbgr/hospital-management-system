FactoryBot.define do
  factory :doctor do
    association :user
    name { Faker::Name.name }
    specialty { "Cardiology" }
  end
end
