Rails.application.routes.draw do

  scope module: 'api' do
    namespace :v1 do

      # Вакансии
      resources :jobs do
        resources :applies, only: [:index]
        resources :geeks, only: [:index]
      end

      # Компании
      resources :companies do
        resources :jobs
        resources :applies, only: [:index]
        resources :geeks, only: [:index]
      end

      # Соискатели
      resources :geeks do
        resources :applies, only: [:index]
      end

      # Отклики
      resources :applies

    end
  end

  match "*path", to: "application#catch_404", via: :all

end