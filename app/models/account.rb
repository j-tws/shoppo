class Account < ApplicationRecord
  def self.from_oauth(oauth_response)
    Account.find_or_create_by(uid: oauth_response[:uid], provider: oauth_response[:provider]) do |acc|
      acc.name = oauth_response[:info][:name]
      acc.email = oauth_response[:info][:email]
    end
  end
end
