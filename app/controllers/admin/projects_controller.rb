class Admin::ProjectsController < ApplicationController
  before_action :authenticate_admin!
  before_action :set_project, only: [:edit, :update, :destroy]

  def index
    @projects = Project.all.order(display_order: :asc)
  end

  def new
    @project = Project.new
  end

  def create
    @project = Project.new(project_params)
    if @project.save
      redirect_to admin_projects_path, notice: 'Project created.'
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @project.update(project_params)
      redirect_to admin_projects_path, notice: 'Project updated.'
    else
      render :edit
    end
  end

  def destroy
    @project.destroy
    redirect_to admin_projects_path, notice: 'Project deleted.'
  end

  private

  def set_project
    @project = Project.find(params[:id])
  end

  def project_params
    params.require(:project).permit(:name, :description, :link_url, :link_label, :display_order, :logo)
  end
end
