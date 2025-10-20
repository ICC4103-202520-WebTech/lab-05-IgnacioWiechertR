class Invoice < ApplicationRecord
  belongs_to :reservation

  before_validation :calculate_totals, on: :create

  enum :status, { pending: 0, paid: 1, cancelled: 2 }, prefix: true

  validates :issued_at, presence: true

  private

  def calculate_totals
    return unless reservation.present? && reservation.room.present?

    nights = reservation.room.price * (reservation.check_out - reservation.check_in).to_i
    services = reservation.service_usages.sum { |u| u.service.price * u.quantity }
    self.nights_subtotal = nights
    self.services_subtotal = services
    self.tax = (nights + services) * 0.15
    self.total = nights + services + tax
  end
end
