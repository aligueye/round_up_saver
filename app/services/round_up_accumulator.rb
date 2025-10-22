# Sweeps pending round-ups into a Transfer when the pool meets/exceeds a threshold.
class RoundUpAccumulator
  DEFAULT_THRESHOLD_CENTS = 1_000 # $10.00

  def self.call(user_id: , threshold_cents: DEFAULT_THRESHOLD_CENTS, lock: true)
    new(user_id: user_id, threshold_cents: threshold_cents, lock: lock).call
  end

  def initialize(user_id:, threshold_cents:, lock:)
    @threshold_cents = threshold_cents
    @lock = lock
    @user_id = user_id
  end

  def call()
    RoundUp.transaction do
      pending = RoundUp.pending_for(@user_id)
      pending = pending.lock if @lock

      total_pool = pending.sum(:amount_cents)

      return nil if total_pool < @threshold_cents 

      # Choose a deterministic subset of round-ups that meets the threshold.
      selected_ids, running = [], 0
      pending.order(:id).find_each do |ru|
        selected_ids << ru.id
        running += ru.amount_cents
        break if running >= @threshold_cents
      end

      transfer = Transfer.create!(
        total_cents: RoundUp.where(id: selected_ids).sum(:amount_cents),
        triggered_at: Time.current,
        user_id: @user_id
      )

      # Mark selected as transferred
      RoundUp.where(id: selected_ids).update_all(
        transfer_id: transfer.id,
        updated_at: Time.current
      )

      transfer
    end
  end
end