class SessionsController < ApplicationController
  helper_method :current_account

  def omniauth
    account = Account.from_oauth(request.env["omniauth.auth"])

    if account.valid?
      session[:account_id] = account.id
      redirect_to search_path
    end
  end

  def destroy
    session[:account_id] = nil
    redirect_to root_path
  end
end
