defmodule AwesomeApiV2.ProfileController do
  use AwesomeApiV2.Web, :controller

  plug AwesomeApiV2.AuthenticateUser when action in [:show]

  plug :scrub_params, "user"         when action in [:create]

  def show(conn, _opt) do
    render(conn, "show.json", user: current_user_of(conn))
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

  # def update(conn, %{"user" => user_params}) do
  #   user = Repo.get!(User, id)
  #   changeset = User.changeset(user, user_params)

  #   case Repo.update(changeset) do
  #     {:ok, user} ->
  #       render(conn, "show.json", user: user)
  #     {:error, changeset} ->
  #       conn
  #       |> put_status(:unprocessable_entity)
  #       |> render(AwesomeApiV2.ChangesetView, "error.json", changeset: changeset)
  #   end
  # end

  def delete(conn, _opt) do
    # Here we use delete! (with a bang) because we expect
    # it to always work (and if it does not, it will raise).
    Repo.delete!(current_user_of(conn))

    send_resp(conn, :no_content, "")
  end

  # PRIVATE METHODS

  defp current_user_of(conn) do
    conn.assigns.current_user
  end
end
