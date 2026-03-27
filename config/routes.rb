Rails.application.routes.draw do
  devise_for :users

  root "pages#landing"

  get "quiz", to: "quiz#show"
  post "quiz/answer", to: "quiz#answer"
  post "quiz/skip", to: "quiz#skip"

  resources :suggested_careers, only: [ :index, :update ]
  resources :matches, only: [ :index ]
  resources :careers, only: [ :show ]

  get "up" => "rails/health#show", as: :rails_health_check
end
