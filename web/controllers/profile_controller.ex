defmodule AwesomeApiV2.ProfileController do
  use AwesomeApiV2.Web, :controller

  plug AwesomeApiV2.AuthenticateUser when action in [:show]

  plug :scrub_params, "user"         when action in [:create]

  def show(conn, _opt) do
    user = conn.assigns.current_user

    render(conn, "show.json", user: user)
  end

  def create(conn, %{ "user" => profile_params } ) do
    changeset = AwesomeApiV2.Profile.registration_changeset(%AwesomeApiV2.User{}, profile_params)

    case Repo.insert(changeset) do
      { :ok, user } ->
        conn
        |> put_status(:created)
        |> put_resp_header("location", profile_path(conn, :show))
        |> render("show.json", user: user)
      { :error, changeset } ->
        conn
        |> put_status(:unprocessable_entity)
        |> render(AwesomeApiV2.ChangesetView, "error.json", changeset: changeset)
    end
  end
end
