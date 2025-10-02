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

        stub.get("/_next/data/some-build-id/en/on-special.json") do |env|
          [
            200,
            { "Content-Type": "application/json" },
            File.read("spec/data/coles_milk_response.json")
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

        allow_any_instance_of(SearchController).to receive(:session).and_return({
          coles_build_id: "some-build-id"
        })

        get "/search", params: { products_search: "blargh item" }

        expect(response.status).to eq(200)

        expect(response.body).to include("Woolworths Onion Brown Bag 1kg")
        expect(response.body).to include("Gravox Brown Onion Liquid Gravy Pouch 165g")
        expect(response.body).to include("Pauls Zymil Lactose Free Full Cream Milk 2 L")
        expect(response.body).to include("Hunt And Brew Extra Protein Low Fat Milk 1 L")
      end
    end
  end
end
