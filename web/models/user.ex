defmodule AwesomeApiV2.User do
  use AwesomeApiV2.Web, :model

  schema "users" do
    field :searchable_fullname, :string
    field :email,               :string
    field :first_name,          :string
    field :last_name,           :string
    field :birthday,            Ecto.DateTime
    field :password_digest,     :string
    field :password,            :string, virtual: true

    timestamps()
  end

  def create_params() do
    [:email, :first_name, :last_name, :birthday, :password_digest, :searchable_fullname]
  end

  @doc """
  Builds a changeset based on the `struct` and `params`.
  """
  def changeset(model, params \\ %{}) do
    model
    |> cast(params, create_params())
    |> validate_required([:email, :first_name])
    |> unique_constraint(:email)
    |> generate_searchable_fullname
  end

  @doc """
  Generates searchable_fullname that is based on first_name and last_name
  """
  def generate_searchable_fullname(changeset) do
    first_name = Ecto.Changeset.get_field(changeset, :first_name)
    last_name  = Ecto.Changeset.get_field(changeset, :last_name)

    searchable_fullname = "#{ first_name } #{ last_name } #{ first_name }"

    Ecto.Changeset.change(changeset, %{ searchable_fullname: searchable_fullname })
  end
end
