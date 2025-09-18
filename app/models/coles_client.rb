class ColesClient
  BASE_URL = "https://www.coles.com.au"

  attr_accessor :connection

  def initialize
    @connection = Faraday.new(
      url: BASE_URL,
      headers: {
        "User-Agent": "Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:143.0) Gecko/20100101 Firefox/143.0",
        "Accept": "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8"
      }
    )
  end

  def search_products(product_name)
    @connection.get(search_product_path, { search: product_name })
  end

  private

  def get_build_id
    @browser = Ferrum::Browser.new(headless: false)
    @browser.go_to(BASE_URL)

    next_data_node = wait_for("script#__NEXT_DATA__")
    @build_id = JSON.parse(next_data_node.content)["buildId"]
  ensure
    @browser.close
  end

  def wait_for(css)
    node = nil
    while node.nil?
      doc = Nokogiri::HTML5.parse(@browser.body)
      node = doc.at_css(css)
      sleep 0.1
    end

    node
  end

  def build_id
    @build_id ||= get_build_id
  end

  def search_product_path
    "/_next/data/#{build_id}/en/on-special.json"
  end
end
