class ProductsController < ApplicationController
  def index
    @products = Product.includes(:category)
  end

  def selected
  product_ids = params[:product_ids] || []
  @selected_products = Product.where(id: product_ids)
  @total_price = @selected_products.sum(&:price)

  respond_to do |format|
    format.html do
      # Redirect HTML request to JSON version
      redirect_to selected_products_path(format: :json, product_ids: product_ids)
    end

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
    