defmodule AwesomeApiV2.Web.ProfileController do
  use AwesomeApiV2.Web.BaseController, :profile

  @required_key "user"

  plug AwesomeApiV2.Web.AuthenticateUser when action in [:show, :update, :delete]
  plug :scrub_params, @required_key      when action in [:create, :update]
  plug :set_resource                     when action in [:show, :delete]

  # GET    api/profile
  # PUT    api/profile
  # PATCH  api/profile
  # DELETE api/profile

  def set_resource(conn, _opt), do: conn |> assign(:resource, conn.assigns.current_user)

  defp creator(conn, %{ "user" => resource_params }), do: AwesomeApiV2.Web.Profile.create conn, resource_params

  defp updater(conn, %{ "user" => resource_params }), do: AwesomeApiV2.Web.Profile.update conn, resource_params
end
