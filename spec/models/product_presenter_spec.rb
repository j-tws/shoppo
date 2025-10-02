RSpec.describe(ProductPresenter, type: :model) do
  describe ".from_product_json" do
    let(:example_ww_product_json) do
      file = File.read("spec/data/ww_milk_response.json")
      JSON.parse(file)["Products"].first
    end

    let(:example_coles_product_json) do
      file = File.read("spec/data/coles_milk_response.json")
      JSON.parse(file).dig("pageProps", "searchResults", "results").first
    end

    it "initializes new instance from woolworths json with correct attributes" do
      product = described_class.from_woolworths_product_json(example_ww_product_json)

      expect(product).to have_attributes(
        name: "Pauls Zymil Lactose Free Full Cream Milk 2L",
        product_image: "https://cdn0.woolworths.media/content/wowproductimages/medium/785722.jpg",
        is_in_stock: true,
        multibuy_data: nil,
        multibuy_description: nil,
        unit: "1L",
        unit_price_sale: 2.95,
        unit_price_before_sale: nil,
        savings_amount: 0.9,
        original_price: 6.8,
        sale_price: 5.9,
        promo_image_path: "https://cdn0.woolworths.media/content/promotiontags/roundel-special-200x200.png"
      )
    end

    it "initializes new instance from coles json with correct attributes" do
      product = described_class.from_coles_product_json(example_coles_product_json)

      expect(product).to have_attributes(
        name: "Milklab Almond Milk 250 Ml",
        product_image: "https://cdn.productimages.coles.com.au/productimages/6/6501075.jpg",
        is_in_stock: nil,
        multibuy_data: nil,
        multibuy_description: "Pick any 3 for $5",
        unit: "l",
        unit_price_sale: nil,
        unit_price_before_sale: 8.0,
        savings_amount: nil,
        original_price: 0.0,
        sale_price: 2.0,
        promo_image_path: nil
      )
    end
  end
end
