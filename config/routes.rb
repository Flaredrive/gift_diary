Rails.application.routes.draw do
  
  scope module: :public do
    root to: "homes#top"
    get "about", to: "homes#about"
    resources :users, only: [:new, :create, :show, :edit, :update, :destroy] do
      member do
        patch :withdraw
      end
    end
    resource :"session", only: [:new, :create, :destroy]
    resources :posts do
      resources :"comments", only: [:create, :edit, :update, :destroy]
      resource :"post_like", only: [:create, :destroy]
    end
    get "search", to: "posts#search"
    resources :comments, only: [] do
      resource :"comment_like", only: [:create, :destroy]
    end
    resources :passwords, param: :token
  end

  namespace :admin do
    root to: "homes#top"
    resources :users, only: [:index, :show, :edit, :update] do
      member do
        patch :withdraw
        patch :reactive
      end
    end
    resource :session, only: [:new, :create, :destroy]
    resources :gender_tags, only: [:create, :index, :show, :edit, :update, :destroy]
    resources :relationship_tags, only: [:create, :index, :show, :edit, :update, :destroy]
    resources :category_tags, only: [:create, :index, :show, :edit, :update, :destroy]
    resources :posts, only: [:index, :show, :edit, :update, :destroy] do
      resources :comments, only: [:index, :edit, :update, :destroy]
    end
    resources :all_comments, only: [:index], controller: "comments"
  end
  
  get "up" => "rails/health#show", as: :rails_health_check
  end