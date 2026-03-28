Rails.application.routes.draw do
  resources :chats do
    resources :messages, only: [ :create ]
  end
  resources :models, only: [ :index, :show ] do
    collection do
      post :refresh
    end
  end
  draw :madmin
  devise_for :users

  root "pages#landing"

  get "quiz", to: "quiz#show"
  post "quiz/answer", to: "quiz#answer"
  post "quiz/skip", to: "quiz#skip"
  get "matching", to: "matching#show"

  get "profile", to: "profiles#show"
  patch "profile", to: "profiles#update"

  resource :claim, only: [ :new, :update ]

  resources :suggested_careers, only: [ :index, :update ]
  resources :matches, only: [ :index ]
  resources :careers, only: [ :show ]

  get "up" => "rails/health#show", as: :rails_health_check
end
