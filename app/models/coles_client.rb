class ColesClient
  BASE_URL = "https://www.coles.com.au"
  ACCEPT_HEADER = "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8"

  class InvalidBuildId < StandardError; end
  class RetryExceededError < StandardError; end

  attr_accessor :connection

  def initialize(user_agent:)
    resi_proxy = Rails.application.credentials.proxy

    proxy_url = URI::HTTP.build(
      host: resi_proxy[:hostname],
      port: resi_proxy[:port],
      userinfo: "#{resi_proxy[:username]}:#{resi_proxy[:password]}"
    ).to_s

    @connection = Faraday.new(
      url: BASE_URL,
      proxy: proxy_url,
      headers: {
        "User-Agent": user_agent,
        "Accept": ACCEPT_HEADER
      }
    )
  end

  def search_products(product_name)
    # chances are build ID have changed
    retryable do
      product_path = "/_next/data/#{ColesBuildId.last.reload.value}/en/on-special.json"
      response = @connection.get(product_path,
        { search: product_name },
        {
          "Accept": "application/json, text/plain, */*"
        }
      )

      if response&.status == 404
        raise InvalidBuildId
      else
        response
      end
    end
  end

  private

  def retryable
    tries = 3

    begin
      yield
    rescue InvalidBuildId
      if (tries -= 1) > 0
        # update coles build ID if stale
        response = @connection.get("/")
        doc = Nokogiri::HTML5.parse(response.body)
        content = doc.at_css("script#__NEXT_DATA__").content
        build_id = JSON.parse(content)["buildId"]

        ColesBuildId.last.update(value: build_id)
        retry
      else
        raise RetryExceededError.new("Exceeded retry error of 3 times")
      end
    end
  end
end
