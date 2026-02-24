RSpec.describe PagesController, type: :request do
  describe "#home" do
    subject { get "/" }

    it "renders the page correctly" do
      subject

      expect(response).to have_http_status(:success)
    end

    context "when user is logged in" do
      it "redirects to the search page" do
        sign_in

        subject
        expect(response.status).to eq(302)
        expect(response.redirect_path).to eq(search_url)
      end
    end

    context "when user is logged in" do
      it "does not redirect" do
        subject
        expect(response.status).to eq(200)
        expect(response.body).to include("Welcome to Shoppo")
      end
    end
  end
end
