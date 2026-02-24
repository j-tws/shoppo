RSpec.describe(WooliesClient, type: :model) do
  describe("#new") do
    it "initialize new Faraday connection with correct arguments" do
      connection_mock = instance_double(Faraday::Connection)
      allow(Faraday).to receive(:new).and_return(connection_mock)

      expect(Faraday).to receive(:new).with(
        {
          url: "https://www.woolworths.com.au",
          headers: {
            "Accept": "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8",
            "User-Agent": "some-agent",
            "Accept-Language": "en,en-US;q=0.7,el;q=0.3",
            "Connection": "keep-alive"
          }
        }
      )

      described_class.new(user_agent: "some-agent")
    end
  end

  describe("#search_products") do
    it "make get request to correct path with the right headers and params" do
      connection_mock = instance_double(Faraday::Connection)
      allow(Faraday).to receive(:new).and_return(connection_mock)

      client = described_class.new(user_agent: "some-agent")
      allow(client).to receive(:woolies_cookie).and_return("very fresh cookie")

      expect(connection_mock).to receive(:get).with(
        "/apis/ui/Search/products",
        {
          searchTerm: "onions",
          isSpecial: true,
          pageSize: 30
        },
        {
          "Cookie": "very fresh cookie",
          "Accept": "application/json, text/plain, */*"
        }
      )

      client.search_products("onions")
    end
  end
end
