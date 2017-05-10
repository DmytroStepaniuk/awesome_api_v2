defmodule AwesomeApiV2.SessionView do
  use AwesomeApiV2.Web, :view

  def render("show.json", %{session: session}) do
    %{data: render_one(session, AwesomeApiV2.SessionView, "session.json")}
  end

  def render("session.json", %{session: session}) do
    %{token: session.token}
  end

  def render("error.json", _assigns) do
    %{errors: "Invalid credentials"}
  end
end
