class Meruproduct < ApplicationRecord
  validates :name, presence: true
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :description, presence: true
  validates :seller_name, presence: true
  validates :seller_rating, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 5 }, allow_nil: true
  validates :status, inclusion: { in: %w[available sold] }
  validates :shipping_fee, inclusion: { in: %w[included excluded] }
end