class SearchController < ApplicationController
  CONTENT_URL = "https://cdn0.woolworths.media"

  def index
    wooly_connection = Faraday.new(
      url: "https://www.woolworths.com.au",
      headers: {
        "User-Agent": "Mozilla/5.0"
      }
    )

    initial_response = wooly_connection.get("/")
    cookie = initial_response.headers["set-cookie"]

    search_response = wooly_connection.get("/apis/ui/Search/products",
      {
        searchTerm: search_params,
        isSpecial: true,
        pageSize: 30
      },
      {
        "Cookie": cookie,
        "User-Agent": "Mozilla/5.0",
        "Accept": "application/json, text/plain, */*"
      }
    )

    products_json = JSON.parse(search_response.body)["Products"]

    @products = if products_json.present?
      products_json.map do |product|
        ProductPresenter.new(product_attributes(product))
      end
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
