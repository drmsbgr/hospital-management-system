class Patient < ApplicationRecord
  belongs_to :user
  has_many :appointments

  validates :name, :email, presence: true
end
