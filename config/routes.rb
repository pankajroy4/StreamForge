Rails.application.routes.draw do
  root "videos#index"
  # resources :videos, only: [:index, :show]

  # routes.rb
get 'videos', to: 'videos#index'
get 'videos/show', to: 'videos#show', as: :video

end
