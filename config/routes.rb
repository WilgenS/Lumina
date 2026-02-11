Rails.application.routes.draw do
  get 'bookings/new'
  get 'bookings/create'
  get 'pages/home'
  get "/articles", to: "articles#index"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Defines the root path route ("/")
  root "pages#home"
  resources :bookings, only: [:new, :create]
end
