defmodule AwesomeApiV2.User do
  use AwesomeApiV2.Web, :model

  schema "users" do
    field :searchable_fullname, :string
    field :email, :string
    field :first_name, :string
    field :last_name, :string
    field :birthday, Ecto.DateTime
    field :password_digest, :string

    timestamps()
  end

  def create_params() do
    [:searchable_fullname, :email, :first_name, :last_name, :birthday, :password_digest]
  end

  @doc """
  Builds a changeset based on the `struct` and `params`.
  """
  def changeset(model, params \\ %{}) do
    model
    |> cast(params, create_params())
    |> validate_required([:email, :first_name])
    |> unique_constraint(:email)
  end
end
