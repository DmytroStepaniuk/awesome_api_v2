defmodule AwesomeApiV2.Web.Builders.Changesets.AuthToken.CreateChangesetBuilder do
  import Joken

  @moduledoc """
    Module that is dedicated to build create changeset for AuthToken (Session) model
  """

  @shortdoc "AuthToken create changeset builder"

  @doc """
  Builds a changeset based on the `struct` and `params`.
  """
  def build(params \\ %{}) do
    %AwesomeApiV2.Web.AuthToken{}
    |> Ecto.Changeset.cast(params, [:push_token, :device_type, :user_id])
    |> Ecto.Changeset.put_change(:value, %{ user_id: params.user_id } |> token |> with_signer(hs256(Application.get_env(:awesome_api_v2, :jwt_secret))) |> sign |> get_compact)
  end
end
