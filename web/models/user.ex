defmodule AwesomeApiV2.User do
  use AwesomeApiV2.Web, :model

  schema "users" do
    field :username,            :string
    field :email,               :string
    field :first_name,          :string
    field :last_name,           :string
    # field :birthday,            Ecto.DateTime
    field :password_digest,     :string
    field :password,            :string, virtual: true

    field :created_at,          Ecto.DateTime

    # timestamps()
  end
end
