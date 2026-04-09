Rails.application.routes.draw do
  root "books#index"

  resources :books do
    resources :borrows
  end

  resources :members
end
