# app/controllers/transfers_controller.rb
class TransfersController < ApplicationController
  before_action :require_login
  skip_before_action :verify_authenticity_token, only: :trigger

  def index
    transfers = Transfer.order(id: :desc).includes(:round_ups)
    render json: transfers.as_json(
      only: [:id, :total_cents, :triggered_at, :created_at],
      include: { round_ups: { only: [:id, :amount_cents, :purchase_id] } }
    )
  end

  def trigger
    user_id = current_user.id if current_user
    puts "Current user ID:"
    puts user_id
    unless user_id
      return render json: { error: "Unauthorized" }, status: :unauthorized
    end

    threshold = params[:threshold_cents].presence&.to_i
    puts "Using threshold:" 
    puts threshold
    transfer = RoundUpAccumulator.call(user_id: user_id, threshold_cents: threshold || RoundUpAccumulator::DEFAULT_THRESHOLD_CENTS)

    if transfer
      render json: {
        id: transfer.id,
        total_cents: transfer.total_cents,
        triggered_at: transfer.triggered_at
      }, status: :created
    else
      render json: { message: "Not enough pending round-ups to trigger a transfer" }, status: :accepted
    end
  end
end