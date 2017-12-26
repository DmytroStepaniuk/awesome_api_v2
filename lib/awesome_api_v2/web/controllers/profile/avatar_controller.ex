defmodule AwesomeApiV2.Web.Profile.AvatarController do
  use AwesomeApiV2.Web.BaseController, :profile

  plug AwesomeApiV2.Web.AuthenticateUser

  #
  # POST   /phoenix/api/avatar
  # DELETE /phoenix/api/avatar
  #

  defp resource_view,        do: AwesomeApiV2.Web.UserView
  defp resource_view_create, do: "user.json"

  defp creator(conn, %{ "attachment" => resource_params }) do
    AwesomeApiV2.Web.Profile.AvatarFactory.create conn, conn.assigns.current_user, resource_params
  end

  defp destroyer(conn, params) do
    AwesomeApiV2.Web.Profile.AvatarDestroyer.destroy conn, conn.assigns.current_user, params
  end
end
