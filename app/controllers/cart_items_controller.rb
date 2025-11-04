class CartItemsController < ApplicationController
  before_action :authenticate_user!

  def create
    cart_item = @current_account.cart_items.build(cart_item_params)
    if cart_item.save
      flash[:success] = "You have added #{cart_item.name} to your shopping cart!"
    else
      flash[:warn] = "Cannot add to cart, item already exists."
    end
    redirect_back_or_to search_path
  end

  def cart_item_params
    params.expect(
      cart_item: [
        :name,
        :image_path,
        :retailer,
        :original_price,
        :sale_price,
        :savings_amount,
        :multibuy_data
      ]
    )
  end
end
