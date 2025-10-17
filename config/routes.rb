# frozen_string_literal: true

Rails.application.routes.draw do
  root to: "code_smell_academy/home#index"

  get "/400", to: "errors#page400", via: :all
  get "/404", to: "errors#page404", via: :all
  get "/422", to: "errors#page422", via: :all
  get "/500", to: "errors#page500", via: :all

  mount Folio::Engine => "/"

  devise_for :users, class_name: "Folio::User",
                     module: "code_smell_academy/folio/users",
                     omniauth_providers: Rails.application.config.folio_users_omniauth_providers

  devise_scope :user do
    get "/users/registrations/edit_password", to: "code_smell_academy/folio/users/registrations#edit_password"
    patch "/users/registrations/update_password", to: "code_smell_academy/folio/users/registrations#update_password"
    get "/users/invitation", to: "code_smell_academy/folio/users/invitations#show", as: nil
    get "/users/auth/conflict", to: "code_smell_academy/folio/users/omniauth_callbacks#conflict"
    get "/users/auth/resolve_conflict", to: "code_smell_academy/folio/users/omniauth_callbacks#resolve_conflict"
    get "/users/auth/new_user", to: "code_smell_academy/folio/users/omniauth_callbacks#new_user"
    post "/users/auth/create_user", to: "code_smell_academy/folio/users/omniauth_callbacks#create_user"
  end

  draw "code_smell_academy/ui"

  scope module: :code_smell_academy, as: :code_smell_academy do
      resource :search, only: %i[show] do
        get :autocomplete
      end
    end

  scope module: :folio do
    namespace :console do
      namespace :code_smell_academy do
      end
    end
  end

  get "/pages", to: "code_smell_academy/pages#index", as: :pages
  resources :pages, controller: "code_smell_academy/pages", only: [:show], path: ""
end
