class HomeController < ApplicationController
  def index
    @news = Content.where(contentable_type: "News").includes(:contentable).order(created_at: :desc)
  end
end
