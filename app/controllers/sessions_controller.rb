class SessionsController < ApplicationController
  helper_method :current_account

  def omniauth
    account = Account.from_oauth(request.env["omniauth.auth"])

    if account.valid?
      session[:account_id] = account.id
      redirect_to root_path
    end
  end
end
