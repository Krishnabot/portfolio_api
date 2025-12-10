class Admin::WorkExperiencesController < ApplicationController
  before_action :authenticate_admin!
  before_action :set_work_experience, only: [:edit, :update, :destroy]

  def index
    @work_experiences = WorkExperience.all.order(:start_date) # You might want desc order or custom
  end

  def new
    @work_experience = WorkExperience.new
  end

  def create
    @work_experience = WorkExperience.new(work_experience_params)
    if @work_experience.save
      redirect_to admin_work_experiences_path, notice: 'Work Experience created.'
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @work_experience.update(work_experience_params)
      redirect_to admin_work_experiences_path, notice: 'Work Experience updated.'
    else
      render :edit
    end
  end

  def destroy
    @work_experience.destroy
    redirect_to admin_work_experiences_path, notice: 'Work Experience deleted.'
  end

  private

  def set_work_experience
    @work_experience = WorkExperience.find(params[:id])
  end

  def work_experience_params
    params.require(:work_experience).permit(:company, :role, :start_date, :end_date, :current, :logo)
  end
end
