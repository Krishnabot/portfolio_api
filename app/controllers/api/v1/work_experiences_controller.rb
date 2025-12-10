class Api::V1::WorkExperiencesController < ApplicationController
  def index
    work_experiences = WorkExperience.all
    render json: work_experiences.map { |work|
      {
        company: work.company,
        role: work.role,
        start_date: work.start_date,
        end_date: work.end_date,
        current: work.current,
        logo_url: work.logo.attached? ? url_for(work.logo) : nil
      }
    }
  end
end
