class Api::V1::ArticlesController < ApplicationController
  def index
    articles = Article.all.order(published_at: :desc)
    render json: articles.map { |article|
      {
        slug: article.slug,
        title: article.title,
        description: article.description,
        published_at: article.published_at.to_date.to_s,
      }
    }
  end

  def show
    article = Article.find_by!(slug: params[:slug])
    render json: {
      slug: article.slug,
      title: article.title,
      description: article.description,
      content: article.content,
      published_at: article.published_at.to_date.to_s,
      author: article.author,
      featured_image_url: article.featured_image.attached? ? url_for(article.featured_image) : nil
    }
  end
end
