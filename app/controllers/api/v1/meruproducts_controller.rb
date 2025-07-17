module Api
  module V1
    class MeruproductsController < ApplicationController
      before_action :authorize_request
      def index
        meruproducts = Meruproduct.all
        render json: meruproducts
      end

      def create
        meruproduct = Meruproduct.new(meruproduct_params)
        if meruproduct.save
          render json: meruproduct, status: :created
        else
          render json: { errors: meruproduct.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def meruproduct_params
        params.require(:meruproduct).permit(
          :name, :price, :description, :image_url, :seller_name, :seller_rating,
          :status, :shipping_fee, :shipping_method, :estimated_delivery, :category
        )
      end
    end
  end
end
