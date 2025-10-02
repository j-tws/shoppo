class SearchController < ApplicationController
  def index
    @woolworths_products = if search_params.present?
      client = WooliesClient.new(user_agent: request.user_agent)

      search_response = client.search_products(search_params)
      products_json = JSON.parse(search_response.body)["Products"].to_a

      products_json.map { ProductPresenter.from_woolworths_product_json(it) }
    else
      []
    end

    @coles_products = if search_params.present?
      coles_client ||= ColesClient.new(user_agent: request.user_agent)

      unless session[:coles_build_id]
        session[:coles_build_id] = coles_client.get_build_id
      end

      search_response = coles_client.search_products(search_params, session[:coles_build_id])
      coles_products_json = JSON.parse(search_response.body)["pageProps"]["searchResults"]["results"]
      coles_products_json.filter_map { ProductPresenter.from_coles_product_json(it) if it["_type"] == "PRODUCT" }
    else
      []
    end
  end

  private

  def search_params
    params[:products_search]
  end
end
