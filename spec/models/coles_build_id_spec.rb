RSpec.describe ColesBuildId, type: :model do
  describe "validations" do
    describe "validate only one record" do
      it "can only have one record in the table" do
        expect do
          ColesBuildId.create!(value: "foo")
          ColesBuildId.create!(value: "bar")
        end.to raise_error(ActiveRecord::RecordInvalid)
      end
    end
  end
end
