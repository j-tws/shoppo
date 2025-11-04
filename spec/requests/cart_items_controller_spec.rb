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
            name: "orange 1kg pack"
          }
        }
        log_in

        post "/cart_items", params: params

        follow_redirect!
        expect(response.body).to include("You have added orange 1kg pack to your shopping cart!")
        expect(Account.last.cart_items.last.name).to eq("orange 1kg pack")
      end

      context "when cart item of same name already exist for account" do
        it "fail saving cart item and show error message" do
          params = {
            cart_item: {
              name: "orange 1kg pack"
            }
          }
          log_in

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

  def log_in
    OmniAuth.config.test_mode = true
    OmniAuth.config.mock_auth[:google_oauth2] = OmniAuth::AuthHash.new(
      {
        provider: "google_oauth2",
        uid: '12345',
        info: {
          "name" => "John Smith",
          "email" => "john.smith@gmail.com",
          "unverified_email" => "john.smith@gmail.com",
          "email_verified" => true,
          "first_name" => "John",
          "last_name" => "Smith"
        }
      }
    )

    Rails.application.env_config["omniauth.auth"] = OmniAuth.config.mock_auth[:google_oauth2]
    get "/auth/google_oauth2/callback"
  end
end
