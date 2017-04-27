defmodule AwesomeApiV2.Profile do
  @doc """
  Builds a changeset based on the `model` and `params`.
  """
  def registration_changeset(model, params \\ :empty) do
    model
      |> Ecto.Changeset.cast(params, create_params())
      |> Ecto.Changeset.validate_length(:email, min: 1, max: 255)
      |> Ecto.Changeset.validate_format(:email, ~r/@/)
      |> Ecto.Changeset.validate_length(:password, min: 6)
      |> Ecto.Changeset.validate_required([:email, :first_name, :password])
      |> Ecto.Changeset.unique_constraint(:email)
      |> generate_searchable_fullname
      |> put_password_hash
  end

  defp put_password_hash(changeset) do
    #
    # TODO: em?
    #
    case changeset do
      %Ecto.Changeset{ valid?: true, changes: %{ password: password } } -> Ecto.Changeset.put_change(
        changeset, :password_digest, Comeonin.Bcrypt.hashpwsalt(password)
      )
      _ -> changeset
    end
  end

  defp generate_searchable_fullname(changeset) do
    case changeset do
      %Ecto.Changeset{ valid?: true, changes: %{ first_name: first_name, last_name: last_name } } -> Ecto.Changeset.put_change(
        changeset, :searchable_fullname, "#{ first_name } #{ last_name } #{ first_name }"
      )
      _ -> changeset
    end
  end

  defp create_params do
    [:email, :first_name, :last_name, :birthday, :password]
  end
end
