RSpec.describe PagesController, type: :request do
  describe "#home" do
    subject { get "/" }

    it "renders the page correctly" do
      subject

      expect(response).to have_http_status(:success)
    end
  end
end
