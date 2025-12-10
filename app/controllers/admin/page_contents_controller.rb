class Admin::PageContentsController < ApplicationController
  before_action :authenticate_admin!
  before_action :set_page_content, only: [:edit, :update, :destroy]

  def index
    @page_contents = PageContent.all.order(:page, :key)
  end

  def new
    @page_content = PageContent.new
  end

  def create
    @page_content = PageContent.new(page_content_params)
    if @page_content.save
      redirect_to admin_page_contents_path, notice: 'Content created.'
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @page_content.update(page_content_params)
      redirect_to admin_page_contents_path, notice: 'Content updated.'
    else
      render :edit
    end
  end

  def destroy
    @page_content.destroy
    redirect_to admin_page_contents_path, notice: 'Content deleted.'
  end

  private

  def set_page_content
    @page_content = PageContent.find(params[:id])
  end

  def page_content_params
    params.require(:page_content).permit(:key, :content, :page)
  end
end
