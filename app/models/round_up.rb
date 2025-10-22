class RoundUp < ApplicationRecord
  belongs_to :purchase
  belongs_to :transfer, optional: true
  belongs_to :user, optional: true

  validates :amount_cents, numericality: { only_integer: true, greater_than: 0 }

  scope :pending_for, ->(user_id) {
    where(transfer_id: nil).where(user_id: user_id)
  }
  scope :pending, -> {
    where(transfer_id: nil)
  }
end
