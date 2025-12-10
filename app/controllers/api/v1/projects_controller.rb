class Api::V1::ProjectsController < ApplicationController
  def index
    projects = Project.all.order(display_order: :asc)
    render json: projects.map { |project|
      {
        id: project.id,
        name: project.name,
        description: project.description,
        link: { href: project.link_url, label: project.link_label },
        logo_url: project.logo.attached? ? url_for(project.logo) : nil
      }
    }
  end
end
