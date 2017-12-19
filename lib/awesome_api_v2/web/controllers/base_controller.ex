defmodule AwesomeApiV2.Web.BaseController do
  defmacro __using__(_opts) do
    quote do
      def create(conn, %{ "session" => resource_params }) do
        user = Repo.get_by(User, email: resource_params["email"])

        cond do
          user && checkpw(resource_params["password"], user.password_digest) ->
            auth_token_params = %{ user_id: user.id }

            {:ok, session} = \
              AwesomeApiV2.Web.Builders.Changesets.AuthToken.CreateChangesetBuilder.build(auth_token_params) |> Repo.insert

            conn
              |> put_status(:created)
              |> render("show.json", session: session)
          user ->
            conn
              |> put_status(:unauthorized)
              |> render("error.json", resource_params)
          true ->
            dummy_checkpw()
            conn
              |> put_status(:unauthorized)
              |> render("error.json", resource_params)
        end
      end

      defoverridable [create: 2]
    end
  end
end
