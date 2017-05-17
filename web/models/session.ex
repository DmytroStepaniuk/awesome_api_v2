defmodule AwesomeApiV2.Session do
  use AwesomeApiV2.Web, :model

  schema "auth_tokens" do
    field :value, :string
    belongs_to :user, AwesomeApiV2.User

    field :created_at,          Ecto.DateTime

    # timestamps()
  end

  @doc """
  Builds a changeset based on the `struct` and `params`.
  """
  def changeset(struct, params \\ %{}) do
    struct
    |> cast(params, [:value, :user_id])
    |> validate_required([:user_id])
  end

  def create_changeset(struct, params \\ %{}) do
    struct
    |> changeset(params)
    |> put_change(:value, SecureRandom.urlsafe_base64())
  end
end
