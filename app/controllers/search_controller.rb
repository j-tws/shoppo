class SearchController < ApplicationController
  before_action :authenticate_user!

  helper_method :woolworths_products, :coles_products, :account_cart_items

  private

  def woolworths_products
    return [] unless search_params.present?

    client = WooliesClient.new(user_agent: request.user_agent)

    search_response = client.search_products(search_params)
    products_json = JSON.parse(search_response.body)["Products"].to_a

    products_json.map { ProductPresenter.from_woolworths_product_json(it) }
  end

  def coles_products
    return [] unless search_params.present?

    coles_client ||= ColesClient.new(user_agent: request.user_agent)

    unless session[:coles_build_id]
      session[:coles_build_id] = coles_client.get_build_id
    end

    search_response = coles_client.search_products(search_params, session[:coles_build_id])
    coles_products_json = JSON.parse(search_response.body)["pageProps"]["searchResults"]["results"]
    coles_products_json.filter_map { ProductPresenter.from_coles_product_json(it) if it["_type"] == "PRODUCT" }
  end

  def account_cart_items
    @account_cart_items ||= current_account.cart_items
  end

  def search_params
    params[:products_search]
  end
end
