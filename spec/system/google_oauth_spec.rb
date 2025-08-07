RSpec.describe("google oauth2 authentication", type: :system) do
  it "successfully authenticate account via google oauth2" do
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

    visit root_path

    click_on "Log in with google"

    expect(page).to have_text("Logged in as john.smith@gmail.com")
    expect(Account.first).to have_attributes(
      name: "John Smith",
      email: "john.smith@gmail.com",
      uid: "12345",
      provider: "google_oauth2"
    )
    expect(page).to have_button("Log out")

    click_on "Log out"
    expect(page).to have_button("Log in with google")

    # clean up to reset omniauth to a consistent state
    OmniAuth.config.test_mode = false
    OmniAuth.config.mock_auth[:google_oauth2] = nil
  end
end
