RSpec.describe(ColesClient, type: :model) do
  describe("#new") do
    it "initialize new Faraday connection with correct arguments" do
      connection_mock = instance_double(Faraday::Connection)
      allow(Faraday).to receive(:new).and_return(connection_mock)

      expect(Faraday).to receive(:new).with(
        {
          url: "https://www.coles.com.au",
          headers: {
            "User-Agent": "some-agent",
            "Accept": "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8"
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

      expect(connection_mock).to receive(:get).with(
        "/_next/data/some-build-id/en/on-special.json",
        { search: "onions" }
      )

      client.search_products("onions", "some-build-id")
    end
  end
end
