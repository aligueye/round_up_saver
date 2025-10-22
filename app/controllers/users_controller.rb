class UsersController < ApplicationController

  def index
    users = User.order(id: :asc)
    render json: users.as_json(only: [:id, :email, :created_at])
  end

  def show
    user = User.find(params[:id])
    render json: user.as_json(only: [:id, :email, :name, :created_at])
  end

  def create
    user = User.new(user_params)
    if user.save
      render json: user.as_json(only: [:id, :email, :name, :created_at]), status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private
  def user_params
    params.require(:user).permit(:email, :name)
  end

end