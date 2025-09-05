class SearchController < ApplicationController
  CONTENT_URL = "https://cdn0.woolworths.media"

  def index
    @products = if search_params.present?
      client = WooliesClient.new(user_agent: request.user_agent)

      search_response = client.search_products(search_params)
      products_json = JSON.parse(search_response.body)["Products"].to_a

      products_json.map { ProductPresenter.new(product_attributes(it)) }
    else
      []
    end
  end

  private

  def search_params
    params[:products_search]
  end

  def product_attributes(product)
    product_info = product["Products"].first

    promo_image = product_info.dig("ImageTag", "TagContent")
    promo_image_path = if promo_image.present?
      CONTENT_URL + promo_image
    else
      nil
    end

    {
      name: product["DisplayName"],
      product_image: product_info["MediumImageFile"],
      is_half_price: product_info["IsHalfPrice"],
      is_online_only: product_info["IsOnlineOnly"],
      is_on_special: product_info["IsOnSpecial"],
      in_store_is_on_special: product_info["InstoreIsOnSpecial"],
      is_edr_special: product_info["IsEdrSpecial"],
      multibuy_data: product_info.dig("CentreTag", "MultibuyData"),
      savings_amount: product_info["SavingsAmount"],
      before_price: product_info["WasPrice"],
      sale_price: product_info["Price"],
      promo_image_path:
    }
  end
end
