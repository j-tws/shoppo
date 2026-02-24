class PagesController < ApplicationController
  def home
    if current_account
      redirect_to search_path
    end
  end
end
