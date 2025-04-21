class UserOrdersController < ApplicationController
  def index
    user = User.find(params[:user_id])
    orders = user.orders.includes(order_items: :product)

    render json: orders.as_json(include: { order_items: { include: :product } })
  end
end