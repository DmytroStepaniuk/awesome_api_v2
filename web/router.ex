defmodule AwesomeApiV2.Router do
  use AwesomeApiV2.Web, :router

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/api", AwesomeApiV2 do
    resources "/users", UserController, only: [:index, :show]

    resources "/profile", ProfileController, singleton: true, only: [:create, :update, :show]

    resources "/session", SessionController, singleton: true, only: [:create]

    pipe_through :api
  end
end
