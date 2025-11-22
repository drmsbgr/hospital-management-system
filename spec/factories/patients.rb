FactoryBot.define do
  factory :patient do
    association :user
    name { Faker::Name.name }
    email { user.email }
  end
end
