class ApplicationController < ActionController::API
  # callback = method call 
  # ! -> most important
  before_action:authenticate_user!

  private
  def authenticate_user!
    # get token from react request header
    # split it in array
    # take last element of array
    token=request.headers["Authorization"]&.split(" ")&.last

    # opposite of if statement
    unless token
      return render json: {
        message:"Token Missing. Please Login."
      }, status: :unauthorized
    end

    # try block
    begin
      decoded_token=JWT.decode(
        token,
        Rails.application.secret_key_base,
        true,
        algorithm:"HS256"
      )

      # collect user_id from decoded token
      user_id=decoded_token.first["user_id"]

      # find specific user using id store it in instance variable
      @current_user=User.find_by(id:user_id)

      # check current_user
      unless @current_user
        return render json:{
          message:"User not found."
        },status: :unauthorized
      end
    
      # catch block
    rescue JWT::DecodeError
      render json: {
        message:"Invalid or Expired token"
      }, status: :unauthorized
    end
  end

  # Return currently authenticated user
  def current_user
    @current_user
  end
end
