RSpec.describe(ProductPresenter, type: :model) do
  describe ".from_product_json" do
    let(:example_product_json) do
      file = File.read("spec/data/ww_milk_response.json")
      JSON.parse(file)["Products"].first
    end

    it "initializes new instance with correct attributes" do
      product = described_class.from_product_json(example_product_json)

      expect(product).to have_attributes(
        name: "Pauls Zymil Lactose Free Full Cream Milk 2L",
        product_image: "https://cdn0.woolworths.media/content/wowproductimages/medium/785722.jpg",
        is_half_price: false,
        is_online_only: false,
        is_on_special: true,
        in_store_is_on_special: true,
        is_edr_special: false,
        is_in_stock: true,
        multibuy_data: nil,
        original_cup_string: "$2.95 / 1L",
        cup_measure: "1L",
        cup_price: 2.95,
        savings_amount: 0.9,
        before_price: 6.8,
        sale_price: 5.9,
        promo_image_path: "https://cdn0.woolworths.media/content/promotiontags/roundel-special-200x200.png"
      )
    end
  end

  describe "#multibuy_format" do
    let(:example_multibuy_product_json) do
      file = File.read("spec/data/ww_onion_response.json")
      JSON.parse(file)["Products"].first
    end

    it "returns correct multibuy string format" do
      product = described_class.from_product_json(example_multibuy_product_json)

      expect(product.multibuy_format).to eq("Buy 2 for $5.00 at $2.50/1KG")
    end
  end
end
