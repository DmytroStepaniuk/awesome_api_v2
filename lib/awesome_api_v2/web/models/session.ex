defmodule AwesomeApiV2.Web.Session do
  use AwesomeApiV2.Web, :model

  schema "api_sessions" do
    field      :token, :string
    belongs_to :user,  AwesomeApiV2.Web.User

    timestamps([
      {:inserted_at, :created_at},
      {:updated_at,  :updated_at},
      {:type,        Ecto.DateTime}
    ])
  end
end

# r = AwesomeApiV2.Web.Session |> where([sessions], sessions.id == ^2) |> AwesomeApiV2.Repo.one
