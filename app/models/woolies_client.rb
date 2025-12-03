class WooliesClient
  BASE_URL = "https://www.woolworths.com.au"
  DEFAULT_PAGE_SIZE = 30
  HOME_PATH = "/"
  SEARCH_PRODUCTS_PATH = "/apis/ui/Search/products"
  ACCEPT_HEADER = "application/json, text/plain, */*"
  ACCEPT_LANGUAGE = "en,en-US;q=0.7,el;q=0.3"

  def initialize(user_agent:)
    @connection = Faraday.new(
      url: BASE_URL,
      headers: {
        "User-Agent": user_agent,
        "Accept-Language": ACCEPT_LANGUAGE
      }
    )
  end

  def search_products(product_name)
    @connection.get(SEARCH_PRODUCTS_PATH,
      {
        searchTerm: product_name,
        isSpecial: true,
        pageSize: DEFAULT_PAGE_SIZE
      },
      {
        "Cookie": woolies_cookie,
        "Accept": ACCEPT_HEADER
      }
    )
  end

  private

  def woolies_cookie
    res = @connection.get(HOME_PATH)
    res.headers["set-cookie"]
  end
end
