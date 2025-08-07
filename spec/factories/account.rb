FactoryBot.define do
  factory :account do
    name { "John Smith" }
    email { "john.smith@gmail.com" }
    provider { "google_oauth2" }
    uid { "12345" }
  end
end
