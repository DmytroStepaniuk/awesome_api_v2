defmodule AwesomeApiV2.UserController do
  use AwesomeApiV2.Web, :controller

  alias AwesomeApiV2.User

  plug AwesomeApiV2.AuthenticateUser

  def index(conn, _params) do
    users = Repo.all(User)

    render(conn, "index.json", users: users)
  end

  def show(conn, %{"id" => id}) do
    user = Repo.get!(User, id)

    render(conn, "show.json", user: user)
  end
end
