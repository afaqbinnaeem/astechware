class BlogsController < ApplicationController
  after_action :set_publishing_cache

  def index; end

  def show
    @article = view_context.blog_article_by_slug(params[:slug])
    if @article.blank? || !view_context.blog_article_published?(@article)
      render "errors/not_found", status: :not_found, layout: "application"
      return
    end
    # Meta and body are rendered in show.html.erb
  end

  private

  def set_publishing_cache
    response.headers["Cache-Control"] = if response.status == 404
      "no-store"
    else
      seconds = (Time.now.utc.next_day.beginning_of_day - Time.now.utc).ceil
      "public, max-age=#{[seconds, 60].max}"
    end
  end
end
