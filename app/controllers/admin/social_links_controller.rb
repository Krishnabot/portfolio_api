class Admin::SocialLinksController < ApplicationController
  before_action :authenticate_admin!
  before_action :set_social_link, only: [:edit, :update, :destroy]

  def index
    @social_links = SocialLink.all.order(display_order: :asc)
  end

  def new
    @social_link = SocialLink.new
  end

  def create
    @social_link = SocialLink.new(social_link_params)
    if @social_link.save
      redirect_to admin_social_links_path, notice: 'Social Link created.'
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @social_link.update(social_link_params)
      redirect_to admin_social_links_path, notice: 'Social Link updated.'
    else
      render :edit
    end
  end

  def destroy
    @social_link.destroy
    redirect_to admin_social_links_path, notice: 'Social Link deleted.'
  end

  private

  def set_social_link
    @social_link = SocialLink.find(params[:id])
  end

  def social_link_params
    params.require(:social_link).permit(:platform, :url, :label, :icon_name, :display_order)
  end
end
