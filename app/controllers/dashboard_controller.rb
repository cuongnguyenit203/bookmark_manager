class DashboardController < ApplicationController
  def index
    @categories = current_user.categories
    @bookmarks = current_user.bookmarks.limit(5)
  end
end
