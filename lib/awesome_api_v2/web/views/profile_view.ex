defmodule AwesomeApiV2.Web.ProfileView do
  use AwesomeApiV2.Web, :view

  # def render("show.json", %{ user: user }) do
  #   render_one(user, AwesomeApiV2.ProfileView, "profile.json")
  # end

  def render("show.json", %{ user: user }) do
    %{
      id:         user.id,
      email:      user.email,
      first_name: user.first_name,
      last_name:  user.last_name
    }
  end

  # def render("profile.json", %{ user: user }) do
  #   %{
  #     id:         user.id,
  #     email:      user.email,
  #     first_name: user.first_name,
  #     last_name:  user.last_name,
  #     birthday:   user.birthday
  #   }
  # end
end
