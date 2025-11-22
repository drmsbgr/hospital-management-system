class User < ApplicationRecord
  include Devise::JWT::RevocationStrategies::JTIMatcher

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :jwt_authenticatable, jwt_revocation_strategy: self

  has_one :doctor
  has_one :patient

  enum :role, { patient: 0, doctor: 1, admin: 2 }, default: :patient
end
