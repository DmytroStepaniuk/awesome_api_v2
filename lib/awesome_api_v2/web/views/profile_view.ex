defmodule AwesomeApiV2.Web.ProfileView do
  use AwesomeApiV2.Web, :view

  import AwesomeApiV2.Web.UserView, only: [render_user_avatar: 1]

  def render("show.json", %{ resource: user }) do
    %{
      id:                   user.id,
      email:                user.email,
      first_name:           user.first_name,
      last_name:            user.last_name,
      username:             user.username,
      avatar:               render_user_avatar(user),
      unreaded_chats_count: 0,
      created_at:           Ecto.DateTime.to_iso8601(user.created_at)
    }
  end

  def render("create.json", %{ resource: user }) do
    %{
      user:    AwesomeApiV2.Web.ProfileView.render("show.json", %{ resource: user }),
      session: %{
        value: List.first(user.auth_tokens).value
      }
    }
  end
end
