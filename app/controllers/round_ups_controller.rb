# app/controllers/round_ups_controller.rb
class RoundUpsController < ApplicationController
  before_action :require_login
  skip_before_action :verify_authenticity_token, only: [:create]

  def index
    @round_ups = RoundUp.where(user_id: current_user.id).order(created_at: :desc)
    render json: @round_ups
  end

  def show
    @round_up = RoundUp.find_by(id: params[:id], user_id: current_user.id)
    if @round_up
      render json: @round_up
    else
      render json: { error: "Not found" }, status: :not_found
    end
  end

  # Figure out why this endpoint does not work. With correct business logic, it really should not be called directly, but still...
  def create
    @round_up = RoundUp.new(round_up_params)
    @round_up.user_id = current_user.id if current_user
    if @round_up.save
      render json: @round_up, status: :created
    else
      render json: { errors: @round_up.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def pending
    @round_ups = RoundUp.where(user_id: current_user.id, transfer_id: nil).order(created_at: :desc)
    render json: {total_cents: @round_ups.sum(:amount_cents), round_ups: @round_ups } 
  end

  def transferred
    @round_ups = RoundUp.where(user_id: current_user.id).where.not(transfer_id: nil).order(created_at: :desc)
    render json: {total_cents: @round_ups.sum(:amount_cents), round_ups: @round_ups } 
  end

  private
  def round_up_params
    params.require(:round_up).permit(:amount_cents, :description)
  end

  
end