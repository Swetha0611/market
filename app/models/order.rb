class Order < ApplicationRecord
   belongs_to :user
  has_many :order_items
  has_many :products, through: :order_items

  # Callback to calculate total_price before saving the order
  before_save :calculate_total_price

  private

  def calculate_total_price
    self.total_price = order_items.sum { |item| item.quantity * item.product.price }
  end
end