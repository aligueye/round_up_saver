class User < ApplicationRecord
    has_many :purchases, dependent: :destroy
    has_one :account, dependent: :destroy
    has_many :transfers, dependent: :destroy
    has_many :round_ups, dependent: :destroy
end
