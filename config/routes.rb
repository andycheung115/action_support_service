Rails.application.routes.draw do
  devise_for :users
  resources :users, only: [:show]
  resources :tweets do
    resources :likes, only: [:create, :destroy]
  end
resources :users, only: [:show]
root to: 'tweets#top'
end
