class Message < ApplicationRecord
  validates :username, presence: true
  validates :content, presence: true, length: { maximum: 50 }
end 