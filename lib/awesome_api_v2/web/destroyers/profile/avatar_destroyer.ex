defmodule AwesomeApiV2.Web.Profile.AvatarDestroyer do
  def destroy(conn, current_user, params) do
    user_changeset = _user_changeset(current_user)

    multi =
      Ecto.Multi.new                               |>
      Ecto.Multi.update(:resource, user_changeset) |>
      Ecto.Multi.run(:file, &remove_avatar(&1))

    AwesomeApiV2.Repo.transaction multi
  end

  defp user_params do
    %{
      avatar_file_name:    nil,
      avatar_file_size:    nil,
      avatar_content_type: nil,
      avatar_updated_at:   nil
    }
  end

  defp remove_avatar(%{ resource: profile }, avatar_params) do
    AwesomeApiV2.Web.User.Avatar.delete(profile.avatar_file_name)
  end

  defp _user_changeset(current_user) do
    Ecto.Changeset.cast(current_user, user_params(), permitted_params())
  end

  defp permitted_params() do
    [:avatar_file_name, :avatar_content_type, :avatar_file_size, :avatar_updated_at]
  end
end
