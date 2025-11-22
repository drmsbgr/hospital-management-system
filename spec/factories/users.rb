FactoryBot.define do
  factory :user do
    email { Faker::Internet.email }
    password { "password" }
    jti { SecureRandom.uuid }
  end
end
