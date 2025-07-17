module Api
  module V1
    class MessagesController < ApplicationController
      before_action :authorize_request

      def index
        
        if params[:keyword].present?
          messages = Message.where("username LIKE ? OR content LIKE ?", "%#{params[:keyword]}%", "%#{params[:keyword]}%")
        else
          messages = Message.all
        end
        render json: messages
      end

      def create
        message = Message.new(message_params)
        if message.save
          render json: message, status: :created
        else
          render json: { errors: message.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def update
        message = Message.find(params[:id])
        if message.update(message_params)
          render json: message
        else
          render json: { errors: message.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def destroy
        message = Message.find(params[:id])
        message.destroy
        head :no_content
      end

      private

      def message_params
        params.require(:message).permit(:username, :content)
      end
    end
  end
end