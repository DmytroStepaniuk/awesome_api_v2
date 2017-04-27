defmodule AwesomeApiV2.ProfileController do
  use AwesomeApiV2.Web, :controller

  # def show(conn, %{ "id" => id }) do
  #   # user = Repo.get!(User, id)

  #   # render(conn, "show.json", user: user)
  # end

  plug :scrub_params, "user" when action in [:create]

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
