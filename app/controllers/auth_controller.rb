class AuthController < ApplicationController
    #  protect_from_forgery with: :null_session
    skip_before_action :verify_authenticity_token, only: :login  # keep sessions

    def login
        user = User.find_by(email: params[:email])
        if user
        session[:user_id] = user.id
        render json: { message: "Logged in successfully." }, status: :ok
        else
        render json: { error: "Invalid email." }, status: :unauthorized
        end
    end

    def logout
        session[:user_id] = nil
        render json: { message: "Logged out successfully." }, status: :ok
    end
    def status
        if current_user
        render json: { user: { id: current_user.id, email: current_user.email, name: current_user.name } }, status: :ok
        else
        render json: { error: "Not logged in." }, status: :unauthorized
        end
    end
end