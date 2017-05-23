defmodule AwesomeApiV2.Web.LobbyChannel do
  use Phoenix.Channel

  require Logger

  def join("lobby", _payload, socket) do
    {:ok, socket}
  end

  def handle_in("new_message", payload, socket) do
    broadcast! socket, "new_message", payload

    Logger.info("message: #{ payload["message"] }")

    Logger.info("name: #{ payload["name"] }")

    # Logger.info(socket)

    {:noreply, socket}
  end
end
