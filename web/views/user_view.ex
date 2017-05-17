defmodule AwesomeApiV2.UserView do
  use AwesomeApiV2.Web, :view

  def render(
    "index.json", %{
      collection: collection,
      page_number: page_number,
      page_size: _page_size,
      total_pages: total_pages,
      total_entries: _total_entries
      }
    ) do
    %{
      collection:   render_many(collection, AwesomeApiV2.UserView, "user.json"),
      total_pages:  total_pages,
      current_page: page_number
    }
  end

  # def render("index.json", %{users: users}) do
  #   %{ data: render_many(users, AwesomeApiV2.UserView, "user.json") }
  # end

  def render("show.json", %{user: user}) do
    render_one(user, AwesomeApiV2.UserView, "user.json")
  end

  def render("user.json", %{user: user}) do
    %{
      id:              user.id,
      email:           user.email,
      first_name:      user.first_name,
      last_name:       user.last_name,
      birthday:        user.birthday,
      created_at:      NaiveDateTime.to_iso8601(user.inserted_at)
    }
  end
end
