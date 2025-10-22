class Transfer < ApplicationRecord
  has_many :round_ups
  belongs_to :user, optional: true

  validates :total_cents, numericality: { only_integer: true, greater_than: 0 }
end
