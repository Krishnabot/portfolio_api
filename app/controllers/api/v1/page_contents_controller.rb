class Api::V1::PageContentsController < ApplicationController
  def index
    contents = PageContent.all
    # Return a map of key => content
    render json: contents.each_with_object({}) { |item, memo|
      memo[item.key] = item.content
    }
  end
end
