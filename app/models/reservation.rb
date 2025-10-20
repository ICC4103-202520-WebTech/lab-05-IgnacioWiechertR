class Reservation < ApplicationRecord
  belongs_to :guest
  belongs_to :room
  has_many :service_usages, dependent: :destroy

enum :status, { active: 0, completed: 1, cancelled: 2 }

  validates :code, presence: true, uniqueness: true
  validates :check_in, :check_out, presence: true

end