Rails.application.routes.draw do
  namespace :api do
    post "register", to: "auth#register"
    post "login", to: "auth#login"
    post "logout", to: "auth#logout"
    get "user/:id", to: "auth#user"

    
    # Task CRUD routes
    resources :tasks, only: [
      :index,
      :show,
      :create,
      :update,
      :destroy
    ]
  end
end
