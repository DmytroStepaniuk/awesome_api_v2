defmodule AwesomeApiV2.UserView do
  use AwesomeApiV2.Web, :view

  def render("index.json", %{users: users}) do
    %{ data: render_many(users, AwesomeApiV2.UserView, "user.json") }
  end

  def render("show.json", %{user: user}) do
    render_one(user, AwesomeApiV2.UserView, "user.json")
  end

  def render("user.json", %{user: user}) do
    %{
      id:                  user.id,
      searchable_fullname: user.searchable_fullname,
      email:               user.email,
      first_name:          user.first_name,
      last_name:           user.last_name,
      birthday:            user.birthday,
      password_digest:     user.password_digest
    }
  end
end
