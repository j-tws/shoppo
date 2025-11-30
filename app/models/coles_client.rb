class ColesClient
  BASE_URL = "https://www.coles.com.au"
  ACCEPT_HEADER = "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8"

  def initialize(user_agent:)
    @connection = Faraday.new(
      url: BASE_URL,
      headers: {
        "User-Agent": user_agent,
        "Accept": ACCEPT_HEADER
      }
    )
  end

  def search_products(product_name)
    product_path = "/_next/data/#{ColesBuildId.last.value}/en/on-special.json"

    @connection.get(product_path, { search: product_name })
  end
end
