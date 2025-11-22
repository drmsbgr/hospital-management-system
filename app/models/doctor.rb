class Doctor < ApplicationRecord
  belongs_to :user
  has_many :appointments
  has_many :availabilities

  validates :name, :specialty, presence: true
end
