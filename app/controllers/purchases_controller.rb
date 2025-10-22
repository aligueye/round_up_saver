# app/controllers/purchases_controller.rb
class PurchasesController < ApplicationController
  before_action :require_login
  skip_before_action :verify_authenticity_token, only: [:create]

  def index
    @purchases = Purchase.order(id: :desc).includes(:round_ups)
    render json: @purchases.as_json(
      only: [:id, :amount_cents, :description, :created_at],
      include: { round_ups: { only: [:id, :amount_cents, :transfer_id] } }
    )
  end

  def create
    cents = if params[:amount_cents].present?
      Integer(params[:amount_cents])
    elsif params[:amount_dollars].present?
      # quick-and-safe dollars→cents conversion (avoids float drift by rounding once)
      (BigDecimal(params[:amount_dollars].to_s) * 100).round.to_i
    else
      return render json: { error: "Provide amount_cents or amount_dollars" }, status: :unprocessable_entity
    end

    if !current_user
      return render json: { error: "Unauthorized" }, status: :unauthorized
    end

    purchase = Purchase.create!(
      amount_cents: cents,
      description: params[:description].presence || "Purchase",
      user_id: current_user.id
    )

    render json: {
      id: purchase.id,
      amount_cents: purchase.amount_cents,
      description: purchase.description,
      round_up_cents: purchase.round_ups.last&.amount_cents
    }, status: :created
  rescue ArgumentError, ActiveRecord::RecordInvalid => e
    render json: { error: e.message }, status: :unprocessable_entity
  end
end