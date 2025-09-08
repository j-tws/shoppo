class SearchController < ApplicationController
  def index
    @products = if search_params.present?
      client = WooliesClient.new(user_agent: request.user_agent)

      search_response = client.search_products(search_params)
      products_json = JSON.parse(search_response.body)["Products"].to_a

      products_json.map { ProductPresenter.from_product_json(it) }
    else
      []
    end
  end

  private

  def search_params
    params[:products_search]
  end
end
