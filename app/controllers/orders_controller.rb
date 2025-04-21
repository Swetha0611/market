class OrdersController < ApplicationController
  def confirm
  @selected_products = Product.where(id: params[:product_ids])
  @total_price = @selected_products.sum(&:price)


  respond_to do |format|
    format.html # renders selected.html.erb
    format.json do
      render json: {
        selected_products: @selected_products.as_json(
          only: [:id, :name, :price],
          include: { category: { only: [:name] } }
        ),
        total_price: @total_price
      }
      end
    end
  end
end