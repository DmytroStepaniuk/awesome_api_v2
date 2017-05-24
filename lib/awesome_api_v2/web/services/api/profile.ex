defmodule AwesomeApiV2.Web.Profile do
  require Logger

  def create(_conn, profile_params \\ :empty) do
    user_changeset = registration_changeset(profile_params)

    multi =
      Ecto.Multi.new                                                  |>
      Ecto.Multi.insert(:user, user_changeset)                        |>
      Ecto.Multi.run(:send_welcome_email, &send_welcome_email(&1))

    AwesomeApiV2.Repo.transaction multi
  end

  def update(conn, user, profile_params \\ :empty) do
    update_changeset(user, profile_params) |> AwesomeApiV2.Repo.update
  end

  #
  # RPIVATE METHODS
  #

  @doc """
  Builds a changeset based on the `%AwesomeApiV2.Web.User{}` and `params`.
  """
  defp registration_changeset(params \\ :empty) do
    %AwesomeApiV2.Web.User{}
      |> Ecto.Changeset.cast(params, create_params())
      |> generate_searchable_fullname
      |> Ecto.Changeset.validate_length(:email, min: 1, max: 255)
      |> Ecto.Changeset.validate_format(:email, ~r/@/)
      |> Ecto.Changeset.validate_length(:password, min: 6)
      |> Ecto.Changeset.validate_confirmation(:password, message: "does not match")
      |> Ecto.Changeset.validate_required([:email, :first_name, :password])
      |> Ecto.Changeset.unique_constraint(:email)
      |> put_password_hash
  end

  defp update_changeset(user, params \\ :empty) do
    user
      |> Ecto.Changeset.cast(params, update_params())
      |> generate_searchable_fullname
      |> Ecto.Changeset.validate_length(:email, min: 1, max: 255)
      |> Ecto.Changeset.validate_format(:email, ~r/@/)
      |> Ecto.Changeset.validate_length(:password, min: 6)
      |> Ecto.Changeset.validate_confirmation(:password, message: "does not match")
      |> Ecto.Changeset.unique_constraint(:email)
      |> put_password_hash
  end

  def send_welcome_email(%{ user: user }) do
    # Exq.enqueue_in(Exq, "default", 15, "WelcomeJob", [user.email, "#{ user.first_name } #{ user.last_name }"])

    Exq.enqueue(Exq, "default", WelcomeJob, [user.email, "#{ user.first_name } #{ user.last_name }"])

    {:ok, "ok"}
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
        changeset, :username, "#{ first_name } #{ last_name } #{ first_name }"
      )
      _ -> changeset
    end
  end

  defp create_params do
    [:email, :first_name, :last_name, :password, :password_confirmation, :username]
  end

  defp update_params do
    [:email, :first_name, :last_name, :password, :password_confirmation, :username]
  end
end
