defmodule AwesomeApiV2.Web.UserController do
  use AwesomeApiV2.Web.BaseController, :profile

  plug AwesomeApiV2.Web.AuthenticateUser
  # plug :set_resource   when action in [:show]
  plug :set_collection when action in [:index]

  # use AwesomeApiV2.Web.UsersSwagger # disabled because of it wasnt implemented yet

  def set_collection(conn, _opt), do: conn |> assign(:collection, AwesomeApiV2.Web.UserSearcher.search_by(conn, conn.query_params))

  def show(conn, %{"id" => id}) do
    user = Repo.get! AwesomeApiV2.Web.User, id

    render(conn, "show.json", user: user)
  end
end
