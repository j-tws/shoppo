RSpec.describe(SessionsController, type: :request) do
  describe "#omniauth" do
    context "when authenticated account does not exist in application" do
      it "creates a new account" do
        expect { sign_in }.to change(Account, :count).by(1)
      end

      it "creates a session of the created account" do
        sign_in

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
      it "does not create new account" do
        account = FactoryBot.create(:account)
        expect { sign_in(account:) }.to change(Account, :count).by(0)
      end

      it "creates a session of the passed in account" do
        account = FactoryBot.create(:account)
        sign_in(account:)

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
      sign_in

      expect(session[:account_id]).to eq(Account.first.id)

      # simulate logout
      delete "/logout"

      expect(session[:acount_id]).to be_nil
    end
  end
end
