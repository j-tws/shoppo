RSpec.describe(Account, type: :model) do
  describe ".from_oauth" do
    context "when there is matching account based on given uid in response" do
      it "returns the matching account" do
        account = FactoryBot.create(:account)

        oauth_response = {
          uid: "12345",
          provider: "google_oauth2",
          info: {
            name: "John Smith",
            email: "john.smith@gmail.com"
          }
        }

        expect { Account.from_oauth(oauth_response) }.not_to change(Account, :count)
        expect(Account.from_oauth(oauth_response)).to eq(account)
      end
    end

    context "when there is no matching account based on given response" do
      it "creates an account with correct attributes" do
        oauth_response = {
          uid: "12345",
          provider: "google_oauth2",
          info: {
            name: "John Smith",
            email: "john.smith@gmail.com"
          }
        }

        expect { Account.from_oauth(oauth_response) }.to change(Account, :count).by(1)
        expect(Account.from_oauth(oauth_response)).to have_attributes(
          uid: "12345",
          provider: "google_oauth2",
          name: "John Smith",
          email: "john.smith@gmail.com"
        )
      end
    end
  end
end
