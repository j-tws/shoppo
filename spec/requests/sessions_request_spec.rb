RSpec.describe(SessionsController, type: :request) do
  describe "#omniauth" do
    subject { get "/auth/google_oauth2/callback" }

    context "when authenticated account does not exist in application" do
      it "creates a account and a session of the created account" do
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

        expect { subject }.to change(Account, :count).by(1)

        subject

        expect(Account.first).to have_attributes(
          name: "John Smith",
          email: "john.smith@gmail.com",
          uid: "12345",
          provider: "google_oauth2"
        )
        expect(session[:account_id]).to eq(Account.first.id)
        expect(response).to have_http_status(:redirect)
      end
    end

    context "when authenticated account exist in application" do
      it "just logs into the account" do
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

        FactoryBot.create(:account)
        Rails.application.env_config["omniauth.auth"] = OmniAuth.config.mock_auth[:google_oauth2]

        expect { subject }.to change(Account, :count).by(0)

        subject

        expect(Account.first).to have_attributes(
          name: "John Smith",
          email: "john.smith@gmail.com",
          uid: "12345",
          provider: "google_oauth2"
        )
        expect(session[:account_id]).to eq(Account.first.id)
        expect(response).to have_http_status(:redirect)
      end
    end
  end

  describe "#logout" do
    subject { delete "/logout" }

    it "clears the account session" do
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

      # simulate login
      get "/auth/google_oauth2/callback"

      expect(session[:account_id]).to eq(Account.first.id)

      # simulate logout
      delete "/logout"

      expect(session[:acount_id]).to be_nil
    end
  end
end
