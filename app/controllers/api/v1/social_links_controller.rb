class Api::V1::SocialLinksController < ApplicationController
  def index
    social_links = SocialLink.all.order(display_order: :asc)
    render json: social_links.map { |link|
      {
        platform: link.platform,
        url: link.url,
        label: link.label,
        icon: link.icon_name
      }
    }
  end
end
