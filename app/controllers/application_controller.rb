class ApplicationController < ActionController::API
  private

  def authorize_request
    header = request.headers['Authorization']
    token = header&.split(' ')&.last
    begin
      decoded = JWT.decode(token, Rails.application.secret_key_base, true, algorithm: 'HS256')
      @current_user_id = decoded[0]['user_id']
    rescue JWT::DecodeError
      render json: { error: 'Unauthorized' }, status: :unauthorized
    end
  end
end