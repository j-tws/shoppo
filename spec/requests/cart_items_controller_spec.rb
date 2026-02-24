RSpec.describe(CartItemsController, type: :request) do
  describe("#create") do
    context "when request is not authenticated" do
      it "redirects back to root page" do
        post "/cart_items"

        expect(response).to have_http_status(:redirect)
        expect(response.redirect_url).to eq(root_url)
      end
    end

    context "when params is valid" do
      it "saves account's cart item" do
        params = {
          cart_item: {
            name: "orange 1kg pack",
            image_path: "http://www.example.com/images/picture.jpg",
            sale_price: 3,
            original_price: 5,
            savings_amount: 2,
            retailer: "bestest retailer"
          }
        }
        sign_in

        post "/cart_items", params: params
        follow_redirect!

        expect(response.body).to include("You have added orange 1kg pack to your shopping cart!")
        expect(Account.last.cart_items.last.name).to eq("orange 1kg pack")
      end

      context "when cart item of same name already exist for account" do
        it "fail saving cart item and show error message" do
          params = {
            cart_item: {
              name: "orange 1kg pack",
              image_path: "http://www.example.com/images/picture.jpg",
              sale_price: 3,
              original_price: 5,
              savings_amount: 2,
              retailer: "bestest retailer"
            }
          }
          sign_in

          post "/cart_items", params: params
          follow_redirect!
          expect(response.body).to include("You have added orange 1kg pack to your shopping cart!")

          post "/cart_items", params: params
          follow_redirect!
          expect(response.body).to include("Cannot add to cart, item already exists.")
          expect(Account.last.cart_items.count).to eq(1)
        end
      end
    end
  end
end
