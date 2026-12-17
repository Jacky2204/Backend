# module Api
class Api::AuthController < ApplicationController

  # Registration and login do not require authentication
    skip_before_action :authenticate_user!, only: [:register, :login]

  # path:POST /api/register
  def register
    # create new user object
    user=User.new(user_params)

    # Public registration always creates a normal user.
    user.role=:user

    # save user and show message, store data and display status in json form.
    # also display error if occured.
    if user.save
      return render json: {
        message:"Registered Successfully",
        user:{
          id: user.id,
          name:user.name,
          email:user.email,
          role:user.role
          # can't add password because this data goes to frontend
        }
      },status: :created # HTTP status code 201
      else
        return render json: {
          error:user.errors.full_messages
        },status: :unprocessable_entity # HTTP status code 422
      
    end
  end

  # path:POST /api/login
  def login
    # find user using email comes from user.
    user=User.find_by(email: params[:email])

    # check user and match both password
    if user&.authenticate(params[:password])
      # create JWT Token
      token=JWT.encode(
        {
          user_id:user.id,
          # add expiry time for 24 hours from now
          exp:24.hours.from_now.to_i
        },
        Rails.application.secret_key_base,
        "HS256"
      )

      # display and send data, message, token in json format
      render json: {
        message:"Login Successfully",
        token:token,
        user:{
          id: user.id,
          name:user.name,
          email:user.email,
          role:user.role
        }
      }, status: :ok # 200
      else 
        return render json: {
          error: "Invalid email or password"
        }, status: :unauthorized # 401
      end
  end

  # path:POST /api/logout
  def logout
    render json: {
    message: "Logout successful"
  }, status: :ok
  end

  def user
  user = User.find_by(id: params[:id])

  if user
    render json: {
      message: "User data found successfully",
      user: {
        id: user.id,
        name: user.name,
        email: user.email,
        role: user.role
      }
    }, status: :ok
  else
    render json: { message: "User not found" }, status: :not_found
  end
  end

  # private method
  private

    # collect all data here
    # user_params -> helper method
    def user_params
      # params	-> Incoming request parameters.
      # .permit	-> Allows permission only for specified parameters.
      params.permit(
        :name,
        :email,
        :password,
        :password_confirmation
      )
    end
end
