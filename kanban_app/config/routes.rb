Rails.application.routes.draw do
  root "columns#index"

  resources :columns do
    resources :tasks   # 🔥 THIS LINE IS MISSING
  end

  get "up" => "rails/health#show", as: :rails_health_check
end