class RoundUpJob < ApplicationJob
  queue_as :default

  retry_on StandardError, attempts: 3

  # Accumulate round-ups into transfers for all users.
  def perform(user_id: nil, threshold_cents: RoundUpAccumulator::DEFAULT_THRESHOLD_CENTS)
    transfer = RoundUpAccumulator.call(user_id: user_id, threshold_cents: threshold_cents)
    Rails.logger.info("[round_up_job] user_id=#{user_id} transfer_id=#{transfer&.id || 'none'}")
  end
end