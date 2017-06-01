defmodule AwesomeApiV2.Web.ChatController do
  use AwesomeApiV2.Web, :controller

  def index(conn, _params) do
    AwesomeApiV2.Web.Endpoint.broadcast! "room:lobby", "new:msg", %{ user: "new:msg" }

    AwesomeApiV2.Web.Endpoint.broadcast! "room:lobby", "update", %{ user: "update" }

    render conn, "lobby.html"
  end
end
