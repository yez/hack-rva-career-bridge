# Below are the routes for madmin
namespace :madmin do
  resources :user_answers
  resources :suggested_careers
  resources :users
  resources :careers
  resources :career_resources
  resources :questions
  root to: "dashboard#show"
end
