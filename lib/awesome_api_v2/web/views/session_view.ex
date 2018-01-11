defmodule AwesomeApiV2.Web.SessionView do
  use AwesomeApiV2.Web, :view

  def render("show.json", %{session: session}) do
    %{
      token: session.value,
      user:  render_one(session.user, AwesomeApiV2.Web.UserView, "show.json")
    }
  end

  def render("session.json", %{session: session}) do
    %{
      token: session.value,
      user:  render_one(user, AwesomeApiV2.Web.UserView, "show.json")
    }
  end

  def render("error.json", _assigns) do
    %{
      errors: "Invalid credentials"
    }
  end
end
