defmodule AwesomeApiV2.Router do
  use AwesomeApiV2.Web, :router

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/api", AwesomeApiV2 do
    resources "/users", UserController, except: [:new, :edit]

    resources "/profile", ProfileController, singleton: true

    pipe_through :api
  end
end
