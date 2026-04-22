Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  get "dashboard", to: "dashboard#index"

  scope "/merchants/:token" do
    get  "/",                   to: "merchants#show",    as: :merchant
    post "/steps/:id/complete", to: "merchants#complete", as: :merchant_step_complete
    post "/steps/:id/stuck",    to: "merchants#stuck",   as: :merchant_step_stuck
  end

  root to: redirect("/dashboard")
end
