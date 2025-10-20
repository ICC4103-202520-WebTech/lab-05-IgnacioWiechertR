class Room < ApplicationRecord
  has_many :reservations, dependent: :destroy

  enum :room_type, { single: 0, double: 1, suite: 2 }

  enum :status, { available: 0, occupied: 1, maintenance: 2 }

  validates :number, presence: true, uniqueness: true
  validates :price, numericality: { greater_than_or_equal_to: 0 }
end