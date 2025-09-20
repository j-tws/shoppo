RSpec.describe(SearchController, type: :request) do
  let(:mock_connection) do
    Faraday.new do |builder|
      builder.adapter :test do |stub|
        stub.get(WooliesClient::HOME_PATH) do |env|
          [
            200,
            { "Content-Type": "text/plain" },
            "ok"
          ]
        end

        stub.get(WooliesClient::SEARCH_PRODUCTS_PATH) do |env|
          [
            200,
            { "Content-Type": "application/json" },
            File.read("spec/data/ww_onion_response.json")
          ]
        end
      end
    end
  end

  describe("GET /search") do
    context "when search params is not provided" do
      it "returns 200 with search field response" do
        get "/search"

        expect(response.status).to eq(200)
        expect(response.body).to have_field("products_search")
      end
    end

    context "when search params is provided" do
      it "returns 200 with product names on page" do
        allow(Faraday).to receive(:new).and_return(mock_connection)

        get "/search", params: { products_search: "brown onion" }

        expect(response.status).to eq(200)
        expect(response.body).to include("Woolworths Onion Brown Bag 1kg")
        expect(response.body).to include("Gravox Brown Onion Liquid Gravy Pouch 165g")
      end
    end
  end
end
