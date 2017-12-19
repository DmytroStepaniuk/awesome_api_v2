defmodule AwesomeApiV2.Web.ProfileView do
  use AwesomeApiV2.Web, :view

  import AwesomeApiV2.Web.UserView, only: [render_user_avatar: 1]

  def render("show.json", %{ resource: resource }) do
    %{
      id:                   resource.id,
      email:                resource.email,
      first_name:           resource.first_name,
      last_name:            resource.last_name,
      username:             resource.username,
      avatar:               render_user_avatar(resource),
      unreaded_chats_count: 0,
      created_at:           Ecto.DateTime.to_iso8601(resource.created_at)
    }
  end
end
