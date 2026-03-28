# Below are the routes for madmin
namespace :madmin do
  resources :user_answers
  resources :suggested_careers
  resources :users
  resources :careers do
    member do
      patch :toggle_active
    end
  end
  resources :career_resources
  resources :questions
  root to: "dashboard#show"
end
