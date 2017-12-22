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

  def update(conn, %{ "user" => user_params }) do
    user = conn.assigns.current_user

    case AwesomeApiV2.Web.Profile.update(conn, user, user_params) do
      { :ok, user } ->
        render(conn, "show.json", user: user)
      { :error, changeset } ->
        conn
        |> put_status(:unprocessable_entity)
        |> render(AwesomeApiV2.Web.ChangesetView, "error.json", changeset: changeset)
    end
  end

  def delete(conn, _opt) do
    # Here we use delete! (with a bang) because we expect
    # it to always work (and if it does not, it will raise).
    Repo.delete!(conn.assigns.current_user)

    send_resp(conn, :no_content, "")
  end
end
