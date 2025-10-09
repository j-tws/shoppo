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

  def search_products(product_name, build_id)
    @connection.get(search_product_path(build_id), { search: product_name })
  end

  def get_build_id
    @browser = Ferrum::Browser.new(headless: false)
    @browser.go_to(BASE_URL)

    next_data_node = wait_for("script#__NEXT_DATA__")
    JSON.parse(next_data_node.content)["buildId"]
  ensure
    @browser.close
  end

  private

  def wait_for(css)
    node = nil
    while node.nil?
      doc = Nokogiri::HTML5.parse(@browser.body)
      node = doc.at_css(css)
      sleep 0.1
    end

    node
  end

  def search_product_path(build_id)
    "/_next/data/#{build_id}/en/on-special.json"
  end
end
