defmodule AwesomeApiV2.PageController do
  use AwesomeApiV2.Web, :controller

  def index(conn, _params) do
    render conn, "index.html"
  end
end
