defmodule AwesomeApiV2.SessionController do
  use AwesomeApiV2.Web, :controller

  require Logger

  alias AwesomeApiV2.Session

  alias AwesomeApiV2.User

  import Comeonin.Bcrypt, only: [checkpw: 2, dummy_checkpw: 0]

  def create(conn, %{"user" => user_params}) do

    Logger.info "------------------"
    Logger.info user_params["email"]
    Logger.info user_params["password"]
    Logger.info "------------------"

    user = Repo.get_by(User, email: user_params["email"])
    cond do
      user && checkpw(user_params["password"], user.password_digest) ->
        session_changeset = Session.create_changeset(%Session{}, %{user_id: user.id})
        {:ok, session} = Repo.insert(session_changeset)
        conn
        |> put_status(:created)
        |> render("show.json", session: session)
      user ->
        conn
        |> put_status(:unauthorized)
        |> render("error.json", user_params)
      true ->
        dummy_checkpw()
        conn
        |> put_status(:unauthorized)
        |> render("error.json", user_params)
    end
  end
end
