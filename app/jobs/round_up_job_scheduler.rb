class RoundUpJobScheduler < ApplicationJob
  queue_as :default

  def perform
    user_ids = RoundUp.pending.distinct.pluck(:user_id)
    user_ids.each do |user_id|
        RoundUpJob.perform_later(user_id: user_id)
        Rails.logger.info("Scheduled RoundUpJob for user_id=#{user_id}")
    end
end
end