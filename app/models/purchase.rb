class Purchase < ApplicationRecord
  has_many :round_ups, dependent: :destroy
  has_one :user

  validates :amount_cents, numericality: { only_integer: true, greater_than: 0 }

  after_create :create_round_up_record

  private

  def create_round_up_record
    # Skip if exact dollar (no round-up needed)
    remainder = amount_cents % 100
    return if remainder.zero?

    round_up_cents = 100 - remainder
    round_ups.create!(amount_cents: round_up_cents, user_id: user_id)
  end
end
