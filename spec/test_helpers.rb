module TestHelpers
  def sign_in(account: nil)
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

    unless account
      FactoryBot.create(:account)
    end

    Rails.application.env_config["omniauth.auth"] = OmniAuth.config.mock_auth[:google_oauth2]

    get "/auth/google_oauth2/callback"
  end
end
