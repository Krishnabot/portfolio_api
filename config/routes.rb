Rails.application.routes.draw do
  # API Routes
  namespace :api do
    namespace :v1 do
      resources :projects, only: [:index]
      resources :articles, only: [:index, :show], param: :slug
      resources :work_experiences, only: [:index]
      resources :social_links, only: [:index]
      get 'content', to: 'page_contents#index'
    end
  end

  # Admin Routes
  namespace :admin do
    root to: 'dashboard#index'
    get 'login', to: 'sessions#new'
    post 'login', to: 'sessions#create'
    delete 'logout', to: 'sessions#destroy'

    resources :projects
    resources :articles
    resources :work_experiences
    resources :social_links
    resources :page_contents
  end

  root to: redirect('/admin')
end
